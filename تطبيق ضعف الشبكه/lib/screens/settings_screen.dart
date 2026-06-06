import 'package:flutter/material.dart';
import 'package:netmind_ai_ultra/main.dart';
import 'package:netmind_ai_ultra/services/firebase_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF020617), Color(0xFF07122F)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: ListView(
          children: [
            Card(
              color: Colors.white.withOpacity(0.06),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: SwitchListTile(
                title: const Text('الوضع الليلي', style: TextStyle(color: Colors.white)),
                value: AppConfig.themeNotifier.value,
                onChanged: (value) {
                  AppConfig.themeNotifier.value = value;
                  setState(() {});
                },
                activeColor: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: Colors.white.withOpacity(0.06),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: SwitchListTile(
                title: const Text('اللغة العربية', style: TextStyle(color: Colors.white)),
                value: AppConfig.localeNotifier.value.languageCode == 'ar',
                onChanged: (value) {
                  AppConfig.localeNotifier.value = Locale(value ? 'ar' : 'en');
                  setState(() {});
                },
                activeColor: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: Colors.white.withOpacity(0.06),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: SwitchListTile(
                title: const Text('الإشعارات', style: TextStyle(color: Colors.white)),
                value: _notifications,
                onChanged: (value) {
                  setState(() {
                    _notifications = value;
                  });
                },
                activeColor: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: Colors.white.withOpacity(0.06),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: ListTile(
                leading: const Icon(Icons.lock, color: Colors.cyanAccent),
                title: const Text('حماية الحساب', style: TextStyle(color: Colors.white)),
                subtitle: const Text('سجّل الخروج أو قم بتعطيل تسجيل الدخول التلقائي.', style: TextStyle(color: Colors.white70)),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
                  onPressed: () async {
                    await FirebaseService.signOut();
                    if (!mounted) return;
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                  child: const Text('تسجيل الخروج'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
