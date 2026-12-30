import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/swim_session.dart';
import 'observability_service.dart';

class NativeHealthService {
  static const _channel = MethodChannel('com.jro.swimtracker/health');

  Future<List<SwimSession>> fetchSwimmingWorkouts({int days = 90}) async {
    try {
      final List<dynamic> result = await _channel.invokeMethod(
        'getSwimmingWorkouts',
        days,
      );

      return result.map((item) {
        final map = Map<String, dynamic>.from(item as Map);
        final startedAt = DateTime.fromMillisecondsSinceEpoch(
            (map['startedAt'] as double).toInt());
        final endedAt = DateTime.fromMillisecondsSinceEpoch(
            (map['endedAt'] as double).toInt());

        return SwimSession(
          startedAt: startedAt,
          endedAt: endedAt,
          durationSeconds: map['durationSeconds'] as int,
          distanceMeters: (map['distanceMeters'] as num).toDouble(),
          heartRateAvg: (map['heartRateAvg'] as num?)?.toDouble(),
          heartRateMax: (map['heartRateMax'] as num?)?.toDouble(),
          calories: (map['calories'] as num?)?.toDouble(),
          source: SwimSessionSource.appleHealth,
        );
      }).toList();
    } on PlatformException catch (e, st) {
      await _recordFailure(e, st);
      return [];
    } catch (e, st) {
      await _recordFailure(e, st);
      // L'écran d'import affiche l'erreur.
      rethrow;
    }
  }

  static Future<void> _recordFailure(Object error, StackTrace stack) =>
      ObservabilityService.recordNonFatal(
        error,
        stack,
        key: 'native_health_import_failure',
        reason: 'native_health_import_failure',
      );
}

final nativeHealthServiceProvider =
    Provider<NativeHealthService>((ref) => NativeHealthService());