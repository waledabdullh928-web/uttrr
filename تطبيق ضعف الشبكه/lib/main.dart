import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:netmind_ai_ultra/screens/ai_screen.dart';
import 'package:netmind_ai_ultra/screens/gaming_screen.dart';
import 'package:netmind_ai_ultra/screens/home_screen.dart';
import 'package:netmind_ai_ultra/screens/login_screen.dart';
import 'package:netmind_ai_ultra/screens/network_analysis_screen.dart';
import 'package:netmind_ai_ultra/screens/security_screen.dart';
import 'package:netmind_ai_ultra/screens/settings_screen.dart';
import 'package:netmind_ai_ultra/screens/splash_screen.dart';
import 'package:netmind_ai_ultra/services/firebase_service.dart';

class AppConfig {
  static final themeNotifier = ValueNotifier<bool>(true);
  static final localeNotifier = ValueNotifier<Locale>(const Locale('ar'));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.init();
  runApp(const NetMindApp());
}

class NetMindApp extends StatelessWidget {
  const NetMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppConfig.themeNotifier,
      builder: (context, isDarkTheme, child) {
        return ValueListenableBuilder<Locale>(
          valueListenable: AppConfig.localeNotifier,
          builder: (context, locale, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'NetMind AI Ultra',
              themeMode: isDarkTheme ? ThemeMode.dark : ThemeMode.light,
              theme: ThemeData(
                brightness: Brightness.light,
                scaffoldBackgroundColor: Colors.black,
                useMaterial3: true,
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
              ),
              darkTheme: ThemeData(
                brightness: Brightness.dark,
                scaffoldBackgroundColor: Colors.black,
                primaryColor: Colors.blueAccent,
                colorScheme: ColorScheme.dark(
                  primary: Colors.blueAccent,
                  secondary: Colors.cyanAccent,
                ),
                textTheme: Theme.of(context)
                    .textTheme
                    .apply(fontFamily: 'Roboto', bodyColor: Colors.white),
                visualDensity: VisualDensity.adaptivePlatformDensity,
              ),
              locale: locale,
              supportedLocales: const [Locale('ar'), Locale('en')],
              routes: {
                '/': (context) => const SplashScreen(),
                '/login': (context) => const LoginScreen(),
                '/home': (context) => const HomeScreen(),
                '/network': (context) => const NetworkAnalysisScreen(),
                '/ai': (context) => const AiScreen(),
                '/gaming': (context) => const GamingScreen(),
                '/security': (context) => const SecurityScreen(),
                '/settings': (context) => const SettingsScreen(),
              },
            );
          },
        );
      },
    );
  }
}
