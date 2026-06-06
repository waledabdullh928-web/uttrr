import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020617), Color(0xFF050E22), Color(0xFF0D1A3A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 40,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  Text(
                    'NetMind AI Ultra',
                    style: TextStyle(
                      color: Colors.blueAccent.shade100,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.5),
                          blurRadius: 16,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'تحليل ذكي للشبكات والإنترنت مباشرة من هاتفك',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            FadeInDown(
              delay: const Duration(milliseconds: 300),
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(140),
                  gradient: RadialGradient(
                    colors: [Colors.blueAccent.withOpacity(0.4), Colors.transparent],
                  ),
                ),
                child: Center(
                  child: Text(
                    'AI',
                    style: TextStyle(
                      color: Colors.blueAccent.shade100,
                      fontSize: 72,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.8),
                          blurRadius: 24,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 80,
              child: Column(
                children: [
                  const CircularProgressIndicator(color: Colors.cyanAccent),
                  const SizedBox(height: 12),
                  Text(
                    'Loading... بدء الفحص',
                    style: TextStyle(color: Colors.blueAccent.shade100, fontSize: 14),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
