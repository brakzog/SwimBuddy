import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Point central de remontée des erreurs de production.
///
/// Ne jamais ajouter ici de coordonnées GPS, e-mail, nom ou autre donnée
/// personnelle. Les informations envoyées doivent rester purement techniques.
class ObservabilityService {
  ObservabilityService._();

  static final Map<String, DateTime> _lastNonFatalReport = {};

  static bool _enabled = true;
  static Future<void> _pendingChange = Future.value();

  /// Active ou coupe Crashlytics et Performance. À appeler au démarrage avec le
  /// choix mémorisé, puis à chaque changement dans Réglages.
  ///
  /// Les SDK natifs gardent ce choix d'un lancement à l'autre. Pour
  /// Crashlytics, il ne s'applique qu'au lancement suivant : les envois faits
  /// depuis Dart sont donc aussi bloqués ici, sans attendre.
  static Future<void> setEnabled(bool enabled) {
    final isReactivation = enabled && !_enabled;
    _enabled = enabled;
    // Un changement à la fois, pour que le dernier choix l'emporte.
    return _pendingChange = _pendingChange.then(
      (_) => _applyChoice(enabled, isReactivation: isReactivation),
    );
  }

  static Future<void> _applyChoice(
    bool enabled, {
    required bool isReactivation,
  }) async {
    final crashlytics = FirebaseCrashlytics.instance;

    // Les rapports gardés sur l'appareil pendant la coupure partiraient à la
    // réactivation. La suppression n'agit que si la collecte est coupée : elle
    // vient donc après une coupure et avant une réactivation, jamais lors d'un
    // démarrage normal.
    if (isReactivation) {
      await _guard(crashlytics.deleteUnsentReports);
    }
    await _guard(() => crashlytics.setCrashlyticsCollectionEnabled(enabled));
    if (!enabled) {
      await _guard(crashlytics.deleteUnsentReports);
    }
    await _guard(() => FirebasePerformance.instance
        .setPerformanceCollectionEnabled(enabled));
  }

  /// Un échec ici ne doit ni bloquer le démarrage ni empêcher la suite.
  static Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } catch (e, st) {
      debugPrint('Réglage des diagnostics en échec : $e\n$st');
    }
  }

  /// Active la remontée des erreurs Flutter et des erreurs asynchrones non
  /// interceptées vers Firebase Crashlytics.
  static void installGlobalCrashHandlers() {
    FlutterError.onError = (details) {
      if (!_enabled) {
        FlutterError.presentError(details);
        return;
      }
      FirebaseCrashlytics.instance.recordFlutterFatalError(details);
    };

    PlatformDispatcher.instance.onError = (error, stack) {
      if (!_enabled) {
        if (kDebugMode) {
          debugPrint('Erreur non interceptée : $error\n$stack');
        }
        return true;
      }
      FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        fatal: true,
        reason: 'uncaught_async_error',
      );
      return true;
    };
  }

  /// Ajoute un breadcrumb technique qui sera joint à un prochain rapport.
  static Future<void> log(String message) async {
    if (!_enabled) return;
    return FirebaseCrashlytics.instance.log(message);
  }

  /// Enregistre une erreur non fatale, avec limitation pour éviter de saturer
  /// Crashlytics lorsqu'un service externe reste indisponible.
  ///
  /// Seuls le type et le code de [error] sont envoyés, jamais son message : il
  /// peut contenir une URL avec coordonnées ou une donnée de santé. Mettre les
  /// détails techniques utiles dans [context].
  static Future<void> recordNonFatal(
    Object error,
    StackTrace stack, {
    required String key,
    required String reason,
    Map<String, Object?> context = const {},
    Duration throttle = const Duration(minutes: 30),
  }) async {
    // Message complet en développement seulement, jamais dans les journaux d'une
    // version publiée.
    if (kDebugMode) {
      debugPrint('$reason : $error\n$stack');
    }
    if (!_enabled) return;

    final now = DateTime.now();
    final previous = _lastNonFatalReport[key];

    if (previous != null && now.difference(previous) < throttle) {
      return;
    }
    _lastNonFatalReport[key] = now;

    final information = <Object>[
      for (final entry in context.entries)
        if (entry.value != null) '${entry.key}=${entry.value}',
    ];

    await FirebaseCrashlytics.instance.recordError(
      _describe(error, reason),
      stack,
      reason: reason,
      information: information,
      fatal: false,
    );
  }

  static String _describe(Object error, String reason) {
    final code = switch (error) {
      FirebaseException(:final code) => code,
      PlatformException(:final code) => code,
      _ => null,
    };
    final suffix = code == null ? '' : ', code=$code';
    return '$reason (${error.runtimeType}$suffix)';
  }
}
