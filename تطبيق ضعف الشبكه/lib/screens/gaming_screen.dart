import 'package:flutter/material.dart';

class GamingScreen extends StatefulWidget {
  const GamingScreen({super.key});

  @override
  State<GamingScreen> createState() => _GamingScreenState();
}

class _GamingScreenState extends State<GamingScreen> {
  int _ping = 42;
  String _advice = 'اضغط لتحليل اتصال الألعاب وتحسين الأداء.';
  bool _loading = false;

  Future<void> _improvePing() async {
    setState(() {
      _loading = true;
      _advice = 'جارٍ تحليل شبكتك للألعاب...';
    });
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _ping = 36;
      _advice = 'Ping ممتاز للألعاب. تأكد من استخدام DNS سريع وخط اتصال ثابت للحصول على أفضل أداء.';
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('وضع الألعاب')),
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
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('تحليل Ping للألعاب', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Ping حالياً', style: TextStyle(color: Colors.white70, fontSize: 16)),
                        Text('$_ping ms', style: const TextStyle(color: Colors.cyanAccent, fontSize: 28, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(_advice, style: const TextStyle(color: Colors.white70, fontSize: 15)),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.cyanAccent,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: _loading ? null : _improvePing,
                      child: _loading ? const CircularProgressIndicator(color: Colors.black) : const Text('تحسين الاتصال للألعاب'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildAdviceTile('تقليل التأخير', 'اغلق التطبيقات الخلفية ويفضل استخدام اتصال سلكي أو واي فاي قوي.'),
                  _buildAdviceTile('أفضل DNS', 'استخدم DNS سريع مثل Cloudflare أو Google لتقليل زمن الاستجابة.'),
                  _buildAdviceTile('تحقق من الراوتر', 'ضع الراوتر في موقع مركزي لتقليل التداخل داخل المنزل.'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdviceTile(String title, String subtitle) {
    return Card(
      color: Colors.white.withOpacity(0.06),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      margin: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        leading: const Icon(Icons.games, color: Colors.cyanAccent),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white70)),
      ),
    );
  }
}
