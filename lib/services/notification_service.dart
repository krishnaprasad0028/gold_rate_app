// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter/material.dart';
// import '../main.dart';
// import '../features/news/pages/news_page.dart';

// class NotificationService {
//   static final FirebaseMessaging _firebaseMessaging =
//       FirebaseMessaging.instance;

//   static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     // Ask permission
//     await _firebaseMessaging.requestPermission();

//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const InitializationSettings initSettings =
//         InitializationSettings(android: androidSettings);

//     await _localNotificationsPlugin.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: (response) {
//         _openNewsPage();
//       },
//     );

//     // Foreground message
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       _showNotification(
//         title: message.notification?.title ?? '',
//         body: message.notification?.body ?? '',
//       );
//     });

//     // App opened from notification (background)
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       _openNewsPage();
//     });
//   }

//   static void _openNewsPage() {
//     navigatorKey.currentState?.push(
//       MaterialPageRoute(builder: (_) => const NewsPage()),
//     );
//   }

//   static Future<void> _showNotification({
//     required String title,
//     required String body,
//   }) async {
//     const AndroidNotificationDetails androidDetails =
//         AndroidNotificationDetails(
//       'gold_news_channel',
//       'Gold News',
//       importance: Importance.max,
//       priority: Priority.high,
//     );

//     const NotificationDetails notificationDetails =
//         NotificationDetails(android: androidDetails);

//     await _localNotificationsPlugin.show(
//       0,
//       title,
//       body,
//       notificationDetails,
//     );
//   }
// }
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:flutter/material.dart';

// import '../main.dart';
// import '../features/news/pages/news_page.dart';

// class NotificationService {
//   static final FirebaseMessaging _firebaseMessaging =
//       FirebaseMessaging.instance;

//   static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   static Future<void> init() async {
//     // ✅ Ask permission (Android 13+)
//     await _firebaseMessaging.requestPermission();

//     // ✅ Create notification channel (REQUIRED Android 8+)
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'gold_news_channel',
//       'Gold News',
//       description: 'Gold price & news updates',
//       importance: Importance.max,
//     );

//     await _localNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);

//     // ✅ Initialize local notifications
//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const InitializationSettings initSettings =
//         InitializationSettings(android: androidSettings);

//     await _localNotificationsPlugin.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: (response) {
//         _openNewsPage();
//       },
//     );

//     // ✅ Foreground notifications
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       _showNotification(
//         title: message.notification?.title ?? '',
//         body: message.notification?.body ?? '',
//       );
//     });

//     // ✅ Background opened from notification
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       _openNewsPage();
//     });
//   }

//   static void _openNewsPage() {
//     navigatorKey.currentState?.push(
//       MaterialPageRoute(builder: (_) => const NewsPage()),
//     );
//   }

//   static Future<void> _showNotification({
//     required String title,
//     required String body,
//   }) async {
//     const AndroidNotificationDetails androidDetails =
//         AndroidNotificationDetails(
//       'gold_news_channel',
//       'Gold News',
//       importance: Importance.max,
//       priority: Priority.high,
//     );

//     const NotificationDetails notificationDetails =
//         NotificationDetails(android: androidDetails);

//     // ✅ Unique ID so notifications don't overwrite
//     await _localNotificationsPlugin.show(
//       DateTime.now().millisecondsSinceEpoch ~/ 1000,
//       title,
//       body,
//       notificationDetails,
//     );
//   }
// }
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: android);

    await _notifications.initialize(settings);
  }

  static Future<void> show(String title, String body) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'smart_channel',
      'Smart Alerts',
      channelDescription: 'Gold price smart alerts',
      importance: Importance.high,
      priority: Priority.high,
    );

    const NotificationDetails details =
        NotificationDetails(android: androidDetails);

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }
}
