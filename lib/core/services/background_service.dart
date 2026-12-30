import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'notification_service.dart';
import '../../features/jellyfish/services/jellyfish_service.dart';

/// Vérifié au lancement et au retour en premier plan.
/// Pas besoin de service natif Android — on utilise AppLifecycleListener.
class BackgroundService {
  final SharedJellyfishFetch _jellyfishFetch;

  BackgroundService(this._jellyfishFetch);

  Future<void> checkAndNotify() async {
    final data = await _jellyfishFetch.fetch();

    if (data.hasAlert && data.nearestKm != null && data.hoursAgo != null) {
      await NotificationService.showJellyfishAlert(
        count: data.alertReportCount,
        km: data.nearestKm!,
        hoursAgo: data.hoursAgo!,
      );
    }
  }
}

final backgroundServiceProvider = Provider<BackgroundService>((ref) {
  // Même service et même récupération que l'accueil.
  return BackgroundService(ref.read(sharedJellyfishFetchProvider));
});
