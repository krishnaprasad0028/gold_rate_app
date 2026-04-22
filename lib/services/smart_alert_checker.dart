import '../constants/notification_texts.dart';
import '../services/price_alert_settings.dart';
import '../services/notification_service.dart';
import '../data/local_storage.dart';

class SmartAlertChecker {
  static Future<void> check(double todayPrice) async {
    if (!PriceAlertSettings.isEnabled()) return;

    final yesterday = LocalStorage.getYesterdayRates();
    if (yesterday == null) return;

    final yesterdayPrice = (yesterday['gold22'] as num).toDouble();
    final diff = todayPrice - yesterdayPrice;

    if (diff <= -100) {
      NotificationService.show(
        NotificationTexts.dropTitle,
        NotificationTexts.dropBody(diff.abs()),
      );
    }

    if (diff >= 100) {
      NotificationService.show(
        NotificationTexts.riseTitle,
        NotificationTexts.riseBody(diff),
      );
    }

    final target = PriceAlertSettings.getTargetPrice();
    if (target != null && todayPrice >= target) {
      NotificationService.show(
        NotificationTexts.targetTitle,
        NotificationTexts.targetBody(todayPrice),
      );
    }
  }
}
