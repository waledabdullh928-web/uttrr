import 'dart:async';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:netmind_ai_ultra/services/api_service.dart';
import 'package:netmind_ai_ultra/services/network_service.dart';
import 'package:netmind_ai_ultra/services/speed_test_service.dart';
import 'package:netmind_ai_ultra/widgets/status_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double downloadSpeed = 0;
  double uploadSpeed = 0;
  int ping = 0;
  int jitter = 0;
  int packetLoss = 0;
  int stability = 0;
  bool scanning = false;
  String aiMessage = 'اضغط على زر AI لتحليل الشبكة تلقائياً.';
  final List<FlSpot> pingSeries = [];

  Future<void> _runSpeedTest() async {
    setState(() {
      scanning = true;
      downloadSpeed = 0;
      uploadSpeed = 0;
      aiMessage = 'جارٍ التحليل...';
    });

    final List<int> pingSamples = [];

    for (var i = 0; i < 4; i++) {
      final sample = await NetworkService.pingHost('google.com');
      pingSamples.add(sample);
      setState(() {
        pingSeries.add(FlSpot(i.toDouble(), sample.toDouble()));
      });
      await Future.delayed(const Duration(milliseconds: 300));
    }

    final metrics = await NetworkService.assessQuality(pingSamples);
    setState(() {
      ping = metrics['ping'] as int;
      jitter = metrics['jitter'] as int;
      packetLoss = metrics['packetLoss'] as int;
      stability = metrics['stability'] as int;
    });

    await SpeedTestService.startDownload(
      onProgress: (percent, speed) {
        setState(() {
          downloadSpeed = speed;
        });
      },
      onDone: (speed) {
        setState(() {
          downloadSpeed = speed;
        });
      },
      onError: (message) {
        debugPrint('Download error: $message');
      },
    );

    await SpeedTestService.startUpload(
      onProgress: (percent, speed) {
        setState(() {
          uploadSpeed = speed;
        });
      },
      onDone: (speed) {
        setState(() {
          uploadSpeed = speed;
        });
      },
      onError: (message) {
        debugPrint('Upload error: $message');
      },
    );

    setState(() {
      scanning = false;
    });
  }

  Future<void> _runAiAnalyze() async {
    final result = await ApiService.analyzeWeakness(
      download: downloadSpeed.round(),
      upload: uploadSpeed.round(),
      ping: ping,
      jitter: jitter,
      packetLoss: packetLoss,
      stability: stability,
    );
    setState(() {
      aiMessage = result;
    });
  }

  Widget _buildChart() {
    return LineChart(
      LineChartData(
        titlesData: FlTitlesData(show: false),
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: pingSeries.isNotEmpty ? pingSeries : [const FlSpot(0, 0), const FlSpot(1, 10)],
            isCurved: true,
            barWidth: 3,
            colors: [Colors.cyanAccent],
            dotData: FlDotData(show: true),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NetMind AI Ultra'),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            onPressed: _runAiAnalyze,
            tooltip: 'AI تحليل',
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF020617), Color(0xFF07122F)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                color: Colors.white.withOpacity(0.08),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      const Text(
                        'قياس السرعة الحية',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          StatusCard(title: 'Download', value: '${downloadSpeed.toStringAsFixed(1)} Mbps', icon: Icons.arrow_downward),
                          StatusCard(title: 'Upload', value: '${uploadSpeed.toStringAsFixed(1)} Mbps', icon: Icons.arrow_upward),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          StatusCard(title: 'Ping', value: '$ping ms', icon: Icons.speed),
                          StatusCard(title: 'Jitter', value: '$jitter ms', icon: Icons.repeat),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          StatusCard(title: 'Packet Loss', value: '$packetLoss%', icon: Icons.signal_cellular_alt),
                          StatusCard(title: 'Stability', value: '$stability%', icon: Icons.shield),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 180,
                        child: _buildChart(),
                      ),
                      const SizedBox(height: 18),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.cyanAccent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: scanning ? null : _runSpeedTest,
                        icon: const Icon(Icons.play_arrow),
                        label: Text(scanning ? 'جارٍ الفحص...' : 'Start Scan'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                color: Colors.white.withOpacity(0.06),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('نتائج الذكاء الاصطناعي', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Text(aiMessage, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildShortcutCard('تحليل الشبكة', Icons.wifi_tethering, '/network'),
                  _buildShortcutCard('ذكاء اصطناعي', Icons.smart_toy, '/ai'),
                  _buildShortcutCard('وضع الألعاب', Icons.videogame_asset, '/gaming'),
                  _buildShortcutCard('الأمان', Icons.security, '/security'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShortcutCard(String title, IconData icon, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
          gradient: LinearGradient(
            colors: [Colors.blueAccent.withOpacity(0.2), Colors.black.withOpacity(0.18)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.cyanAccent, size: 34),
            const SizedBox(height: 14),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
