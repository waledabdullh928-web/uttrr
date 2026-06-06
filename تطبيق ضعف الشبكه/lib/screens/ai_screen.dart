import 'package:flutter/material.dart';
import 'package:netmind_ai_ultra/services/api_service.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  bool _loading = false;
  String _analysis = 'اضغط أحد الأزرار للحصول على تحليل AI احترافي.';

  Future<void> _run(String type) async {
    setState(() {
      _loading = true;
      _analysis = 'جارٍ تحليل الشبكة...';
    });
    String result;
    switch (type) {
      case 'dns':
        result = await ApiService.suggestDns();
        break;
      case 'games':
        result = await ApiService.analyzeGames(ping: 45);
        break;
      case 'router':
        result = await ApiService.bestRouterPlacement();
        break;
      case 'security':
        result = await ApiService.securityReview();
        break;
      default:
        result = await ApiService.analyzeWeakness(download: 40, upload: 12, ping: 45, jitter: 18, packetLoss: 2, stability: 78);
    }
    setState(() {
      _analysis = result;
      _loading = false;
    });
  }

  Widget _buildButton(String label, IconData icon, VoidCallback action) {
    return Expanded(
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.cyanAccent,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        icon: Icon(icon),
        label: Text(label, textAlign: TextAlign.center),
        onPressed: _loading ? null : action,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ذكاء اصطناعي')),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF050A1F), Color(0xFF07112F)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: Column(
          children: [
            Card(
              color: Colors.white.withOpacity(0.07),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('AI Network Intelligence', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(
                      _analysis,
                      style: const TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                    if (_loading)
                      const Padding(
                        padding: EdgeInsets.only(top: 12),
                        child: LinearProgressIndicator(color: Colors.cyanAccent),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(children: [
              _buildButton('أفضل DNS', Icons.dns, () => _run('dns')),
              const SizedBox(width: 12),
              _buildButton('تحليل الألعاب', Icons.videogame_asset, () => _run('games')),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              _buildButton('أفضل مكان للراوتر', Icons.router, () => _run('router')),
              const SizedBox(width: 12),
              _buildButton('تحليل الأمان', Icons.security, () => _run('security')),
            ]),
          ],
        ),
      ),
    );
  }
}
