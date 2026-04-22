// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'app.dart';
// import 'firebase_options.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );
//   runApp(const MyApp());
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';

// import 'app.dart';
// import 'firebase_options.dart';
// import 'services/notification_service.dart';

// // ✅ REQUIRED for notification → page navigation
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   // ✅ Initialize notifications
//   await NotificationService.init();

//   runApp(const MyApp());
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';

// import 'app.dart';
// import 'firebase_options.dart';
// import 'services/notification_service.dart';
// import './features/splash/splash_screen.dart'; // ✅ ADD THIS

// // ✅ REQUIRED for notification → page navigation
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   // ✅ Initialize notifications
//   await NotificationService.init();

//   runApp(const MyApp());
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';

// import 'app.dart';
// import 'firebase_options.dart';
// import 'services/notification_service.dart';

// // ✅ Global navigator for notification routing
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   await NotificationService.init();

//   runApp(const MyApp());

//   // ✅ When app opened from background by notification
//   FirebaseMessaging.onMessageOpenedApp.listen((message) {
//     _goHome();
//   });

//   // ✅ When app launched from terminated state by notification
//   final initialMessage = await FirebaseMessaging.instance.getInitialMessage();

//   if (initialMessage != null) {
//     _goHome();
//   }
// }

// void _goHome() {
//   navigatorKey.currentState?.pushNamedAndRemoveUntil(
//     '/home',
//     (route) => false,
//   );
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';

// import 'app.dart';
// import 'firebase_options.dart';
// import 'services/notification_service.dart';

// // ✅ Global navigator for notification routing
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   // ✅ Initialize notifications (ALL click handling is inside this)
//   await NotificationService.init();

//   runApp(const MyApp());
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// import 'app.dart';
// import 'firebase_options.dart';
// import 'services/notification_service.dart';

// // ✅ Global navigator for notification routing
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // 🔥 Firebase init
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   // 🔔 Notification init
//   await NotificationService.init();

//   // 📦 Hive local storage init
//   await Hive.initFlutter();
//   await Hive.openBox('goldBox');

//   runApp(const MyApp());
// }
// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:hive_flutter/hive_flutter.dart';

// import 'app.dart';
// import 'firebase_options.dart';
// import 'services/notification_service.dart';
// import 'services/local_alert_service.dart'; // ✅ ADD THIS

// // ✅ Global navigator for notification routing
// final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // 🔥 Firebase init
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   // 🔔 Firebase push notifications
//   await NotificationService.init();

//   // 🔔 Local smart alerts (daily reminder)
//   await LocalAlertService.init(); // ✅ ADD THIS

//   // 📦 Hive local storage init
//   await Hive.initFlutter();
//   await Hive.openBox('goldBox');

//   runApp(const MyApp());
// }
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'app.dart';
import 'firebase_options.dart';
import 'services/notification_service.dart';
import 'services/local_alert_service.dart';

// ✅ Global navigator for notification routing
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔥 Firebase init
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  /// 📢 Initialize AdMob
  await MobileAds.instance.initialize();

  /// 🔔 Firebase push notifications
  await NotificationService.init();

  /// 🔔 Local smart alerts (daily reminder)
  await LocalAlertService.init();

  /// 📦 Hive local storage init
  await Hive.initFlutter();
  await Hive.openBox('goldBox');

  runApp(const MyApp());
}
