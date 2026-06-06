import 'package:flutter/material.dart';
import 'package:netmind_ai_ultra/services/network_service.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  List<LocalDevice> _currentDevices = [];
  List<LocalDevice> _previousDevices = [];
  String _alert = 'التحقق من الأجهزة المخترقة. اضغط تحديث للكشف.';
  bool _loading = false;

  Future<void> _refreshDevices() async {
    setState(() {
      _loading = true;
      _alert = 'جارٍ فحص الأجهزة...';
    });
    final devices = await NetworkService.scanLocalDevices(maxHosts: 25);
    final newDeviceCount = devices.where((device) => !_previousDevices.any((saved) => saved.ip == device.ip)).length;
    setState(() {
      _previousDevices = [..._currentDevices];
      _currentDevices = devices;
      _alert = newDeviceCount > 0
          ? 'تم اكتشاف $newDeviceCount جهاز جديد. يرجى التحقق من الأجهزة المجهولة.'
          : 'لا توجد أجهزة غريبة حالياً. الشبكة مستقرة.';
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('صفحة الحماية')),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF020417), Color(0xFF031328)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: Column(
          children: [
            Card(
              color: Colors.white.withOpacity(0.08),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const ListTile(
                      leading: Icon(Icons.shield, color: Colors.cyanAccent, size: 34),
                      title: Text('مراقبة الشبكة الحية', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                      subtitle: Text('تعقب دخول جهاز جديد وتحذير تلقائي.', style: TextStyle(color: Colors.white70)),
                    ),
                    const SizedBox(height: 12),
                    Text(_alert, style: const TextStyle(color: Colors.white70, fontSize: 15)),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyanAccent,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: _loading ? null : _refreshDevices,
                      child: _loading ? const CircularProgressIndicator(color: Colors.black) : const Text('تحديث الكشف'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Expanded(
              child: _currentDevices.isEmpty
                  ? Center(
                      child: Text(_alert, style: const TextStyle(color: Colors.white70, fontSize: 16), textAlign: TextAlign.center),
                    )
                  : ListView.builder(
                      itemCount: _currentDevices.length,
                      itemBuilder: (context, index) {
                        final device = _currentDevices[index];
                        final isNew = !_previousDevices.any((saved) => saved.ip == device.ip);
                        return Card(
                          color: isNew ? Colors.red.withOpacity(0.12) : Colors.white.withOpacity(0.06),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: Icon(isNew ? Icons.warning : Icons.check_circle, color: isNew ? Colors.redAccent : Colors.cyanAccent),
                            title: Text(device.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            subtitle: Text('IP: ${device.ip}\nType: ${device.type}', style: const TextStyle(color: Colors.white70)),
                            isThreeLine: true,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
