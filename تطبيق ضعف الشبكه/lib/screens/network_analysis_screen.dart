import 'package:flutter/material.dart';
import 'package:netmind_ai_ultra/services/network_service.dart';

class NetworkAnalysisScreen extends StatefulWidget {
  const NetworkAnalysisScreen({super.key});

  @override
  State<NetworkAnalysisScreen> createState() => _NetworkAnalysisScreenState();
}

class _NetworkAnalysisScreenState extends State<NetworkAnalysisScreen> {
  bool _loading = false;
  List<LocalDevice> _devices = [];
  String _status = 'اضغط مسح الشبكة للحصول على الأجهزة المتصلة.';

  Future<void> _scanDevices() async {
    setState(() {
      _loading = true;
      _status = 'جارٍ مسح الشبكة المحلية...';
      _devices = [];
    });
    final devices = await NetworkService.scanLocalDevices(maxHosts: 25);
    setState(() {
      _devices = devices;
      _loading = false;
      _status = devices.isEmpty ? 'لم يتم العثور على أجهزة نشطة.' : 'تم العثور على ${devices.length} جهاز.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تحليل الشبكة')),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF020617), Color(0xFF08112D)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: Column(
          children: [
            Card(
              color: Colors.white.withOpacity(0.08),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
              child: ListTile(
                title: const Text('كشف الأجهزة المتصلة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                subtitle: Text(_status, style: const TextStyle(color: Colors.white70)),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent, foregroundColor: Colors.black),
                  onPressed: _loading ? null : _scanDevices,
                  child: _loading ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('مسح الشبكة'),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _devices.isEmpty
                  ? Center(
                      child: Text(
                        _status,
                        style: const TextStyle(color: Colors.white70, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView.builder(
                      itemCount: _devices.length,
                      itemBuilder: (context, index) {
                        final device = _devices[index];
                        return Card(
                          color: Colors.white.withOpacity(0.06),
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                          child: ListTile(
                            leading: const Icon(Icons.devices, color: Colors.cyanAccent),
                            title: Text(device.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            subtitle: Text('IP: ${device.ip}\nMAC: ${device.mac}\nType: ${device.type}', style: const TextStyle(color: Colors.white70)),
                            trailing: Icon(Icons.signal_cellular_alt, color: Colors.lightGreenAccent.shade200),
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
