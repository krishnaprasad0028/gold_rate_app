import 'dart:async';
import 'package:flutter/material.dart';
import '../home/pages/home_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scale = Tween(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _fade = Tween(begin: 0.0, end: 1.0).animate(_controller);

    _controller.forward();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // 📱 Responsive sizing
    final logoBox = size.width * 0.42; // adapts to screen
    final titleSize = size.width * 0.06;
    final subtitleSize = size.width * 0.038;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/gold_bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: logoBox,
                    height: logoBox,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(logoBox * 0.18),
                      color: Colors.white.withOpacity(0.15),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(logoBox * 0.12),
                      child: Image.asset(
                        "assets/icon/logo.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(height: size.height * 0.025),
                  Text(
                    "GOLD PRICE LIVE",
                    style: TextStyle(
                      fontSize: titleSize.clamp(18, 28),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                      color: const Color(0xFF3A2A00),
                    ),
                  ),
                  SizedBox(height: size.height * 0.005),
                  Text(
                    "Gold Price Live Updates 24 x 7",
                    style: TextStyle(
                      fontSize: subtitleSize.clamp(12, 18),
                      color: const Color(0xFF6B4B00),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
