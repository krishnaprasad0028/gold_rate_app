// import 'package:hive/hive.dart';

// class PriceAlertSettings {
//   static final _box = Hive.box('goldBox');

//   static void setTargetPrice(double price) {
//     _box.put('target_price', price);
//   }

//   static double? getTargetPrice() {
//     return _box.get('target_price');
//   }

//   static void enableSmartAlerts(bool value) {
//     _box.put('smart_alerts', value);
//   }

//   static bool isEnabled() {
//     return _box.get('smart_alerts') ?? true;
//   }
// }
import 'package:hive/hive.dart';

class PriceAlertSettings {
  static final Box _box = Hive.box('goldBox');

  static const String _enabledKey = "alerts_enabled";
  static const String _targetKey = "target_price";

  // 🔔 Enable / Disable alerts
  static bool isEnabled() {
    return _box.get(_enabledKey, defaultValue: true);
  }

  static void setEnabled(bool value) {
    _box.put(_enabledKey, value);
  }

  // 🎯 Target price
  static double? getTargetPrice() {
    final val = _box.get(_targetKey);
    if (val == null) return null;
    return (val as num).toDouble();
  }

  static void setTargetPrice(double price) {
    _box.put(_targetKey, price);
  }
}
