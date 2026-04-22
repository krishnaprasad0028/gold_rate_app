// import 'package:hive/hive.dart';

// class LocalStorage {
//   static final Box box = Hive.box('goldBox');

//   static void saveTodayRates({
//     required double gold22,
//     required double gold24,
//     required double silver,
//   }) {
//     final today = DateTime.now().toString().split(' ')[0];

//     box.put(today, {
//       'gold22': gold22,
//       'gold24': gold24,
//       'silver': silver,
//       'date': today,
//     });
//   }

//   static Map<String, dynamic>? getTodayRates() {
//     final today = DateTime.now().toString().split(' ')[0];
//     return box.get(today)?.cast<String, dynamic>();
//   }

//   static Map<String, dynamic>? getYesterdayRates() {
//     final yesterday = DateTime.now()
//         .subtract(const Duration(days: 1))
//         .toString()
//         .split(' ')[0];
//     return box.get(yesterday)?.cast<String, dynamic>();
//   }

//   static List<Map<String, dynamic>> getAllRates() {
//     return box.values.map((e) => Map<String, dynamic>.from(e)).toList();
//   }
// }
// import 'package:hive/hive.dart';

// class LocalStorage {
//   static final Box box = Hive.box('goldBox');

//   // 📅 Save today's rates
//   static void saveTodayRates({
//     required double gold22,
//     required double gold24,
//     required double silver,
//   }) {
//     final today = DateTime.now().toIso8601String().split('T')[0];

//     box.put(today, {
//       'gold22': gold22,
//       'gold24': gold24,
//       'silver': silver,
//       'date': today,
//     });
//   }

//   // 📌 Get today's saved data
//   static Map<String, dynamic>? getTodayRates() {
//     final today = DateTime.now().toIso8601String().split('T')[0];
//     final data = box.get(today);
//     return data == null ? null : Map<String, dynamic>.from(data);
//   }

//   // ⏪ Get yesterday's data
//   static Map<String, dynamic>? getYesterdayRates() {
//     final yesterday = DateTime.now()
//         .subtract(const Duration(days: 1))
//         .toIso8601String()
//         .split('T')[0];

//     final data = box.get(yesterday);
//     return data == null ? null : Map<String, dynamic>.from(data);
//   }

//   // 📈 Get full history
//   static List<Map<String, dynamic>> getAllRates() {
//     return box.values.map((e) => Map<String, dynamic>.from(e)).toList();
//   }

//   // 🔥 NEW — calculate price change safely
//   static double calculateChange(double today, double yesterday) {
//     return today - yesterday;
//   }
// }
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

class LocalStorage {
  static final Box box = Hive.box('goldBox');

  // 📅 Save today's rates (ALWAYS keep latest of the day)
  static void saveTodayRates({
    required double gold22,
    required double gold24,
    required double silver,
  }) {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // Always overwrite today's entry with latest rate
    box.put(today, {
      'gold22': gold22,
      'gold24': gold24,
      'silver': silver,
      'date': today,
      'updatedAt': DateTime.now().toIso8601String(), // optional
    });
  }

  // 📌 Get today's saved data
  static Map<String, dynamic>? getTodayRates() {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final data = box.get(today);
    return data == null ? null : Map<String, dynamic>.from(data);
  }

  // ⏪ Get yesterday's latest saved rate
  static Map<String, dynamic>? getYesterdayRates() {
    final all = getAllRates();

    if (all.length < 2) return null;

    return all[1]; // second newest day
  }

  // 📈 Get full history sorted (latest day first)
  static List<Map<String, dynamic>> getAllRates() {
    final values = box.values.map((e) => Map<String, dynamic>.from(e)).toList();

    values.sort((a, b) => b['date'].compareTo(a['date']));

    return values;
  }

  // 🔥 Calculate change safely
  static double calculateChange(double today, double yesterday) {
    return today - yesterday;
  }
}
