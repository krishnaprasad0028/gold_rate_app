// import 'package:flutter/material.dart';
// import 'core/theme/app_theme.dart';
// import 'features/home/pages/home_page.dart';

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.darkTheme,
//       home: const HomePage(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'core/theme/app_theme.dart';
// import 'features/home/pages/home_page.dart';
// import 'main.dart'; // ✅ IMPORTANT: import navigatorKey

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       navigatorKey: navigatorKey, // ✅ REQUIRED for notification navigation
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.darkTheme,
//       home: const HomePage(),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'core/theme/app_theme.dart';
// import 'features/home/pages/home_page.dart';
// import 'main.dart'; // ✅ navigatorKey
// import './features/splash/splash_screen.dart'; // ✅ ADD THIS

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       navigatorKey: navigatorKey, // ✅ notification navigation works
//       debugShowCheckedModeBanner: false,
//       theme: AppTheme.darkTheme,

//       // ✅ SPLASH FIRST
//       home: const SplashScreen(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/home/pages/home_page.dart';
import 'main.dart'; // navigatorKey
import 'features/splash/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,

      // Splash always loads first normally
      home: const SplashScreen(),

      // Named route for notifications (extra safe)
      routes: {
        '/home': (_) => const HomePage(),
      },
    );
  }
}
