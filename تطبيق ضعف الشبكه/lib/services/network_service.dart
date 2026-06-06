import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:wifi_iot/wifi_iot.dart';

class NetworkDetails {
  final String? ssid;
  final String? bssid;
  final String? ip;
  final String? gateway;
  final String? subnet;
  final String? connectionType;

  NetworkDetails({
    this.ssid,
    this.bssid,
    this.ip,
    this.gateway,
    this.subnet,
    this.connectionType,
  });
}

class LocalDevice {
  final String ip;
  final String name;
  final String mac;
  final String type;
  final int signal;

  LocalDevice({
    required this.ip,
    required this.name,
    required this.mac,
    required this.type,
    required this.signal,
  });
}

class NetworkService {
  static final Connectivity _connectivity = Connectivity();
  static final NetworkInfo _networkInfo = NetworkInfo();

  static Future<String> getConnectivityStatus() async {
    final status = await _connectivity.checkConnectivity();
    switch (status) {
      case ConnectivityResult.wifi:
        return 'Wi-Fi';
      case ConnectivityResult.mobile:
        return 'Mobile';
      default:
        return 'Offline';
    }
  }

  static Future<NetworkDetails> getNetworkDetails() async {
    final ssid = await _networkInfo.getWifiName();
    final bssid = await _networkInfo.getWifiBSSID();
    final ip = await _networkInfo.getWifiIP();
    final gateway = await _networkInfo.getWifiGatewayIP();
    final subnet = await _networkInfo.getWifiSubmask();
    final status = await getConnectivityStatus();

    return NetworkDetails(
      ssid: ssid,
      bssid: bssid,
      ip: ip,
      gateway: gateway,
      subnet: subnet,
      connectionType: status,
    );
  }

  static Future<int> pingHost(String host, {int timeoutMs = 2000}) async {
    final stopwatch = Stopwatch()..start();
    try {
      final socket = await Socket.connect(host, 80, timeout: Duration(milliseconds: timeoutMs));
      socket.destroy();
      stopwatch.stop();
      return stopwatch.elapsedMilliseconds;
    } catch (_) {
      stopwatch.stop();
      return timeoutMs;
    }
  }

  static Future<List<LocalDevice>> scanLocalDevices({int maxHosts = 20}) async {
    final List<LocalDevice> devices = [];
    final ip = await _networkInfo.getWifiIP();
    if (ip == null || ip.isEmpty) {
      return devices;
    }
    final segments = ip.split('.');
    if (segments.length != 4) return devices;
    final base = '${segments[0]}.${segments[1]}.${segments[2]}';
    final sampleCount = maxHosts.clamp(8, 30);
    final futures = <Future<void>>[];

    for (var i = 1; i <= sampleCount; i++) {
      final target = '$base.$i';
      if (target == ip) continue;
      futures.add(_probeHost(target).then((device) {
        if (device != null) {
          devices.add(device);
        }
      }));
    }

    await Future.wait(futures);
    return devices;
  }

  static Future<LocalDevice?> _probeHost(String address) async {
    try {
      final socket = await Socket.connect(address, 80, timeout: const Duration(milliseconds: 400));
      socket.destroy();
      final name = await _reverseLookup(address);
      return LocalDevice(
        ip: address,
        name: name ?? 'Unknown device',
        mac: 'Unavailable',
        type: _guessDeviceType(name),
        signal: 0,
      );
    } catch (_) {
      return null;
    }
  }

  static String _guessDeviceType(String? name) {
    final lower = name?.toLowerCase() ?? '';
    if (lower.contains('phone')) return 'Mobile';
    if (lower.contains('laptop') || lower.contains('pc')) return 'Computer';
    if (lower.contains('printer')) return 'Printer';
    if (lower.contains('tv') || lower.contains('smart')) return 'TV/IoT';
    return 'Unknown';
  }

  static Future<String?> _reverseLookup(String address) async {
    try {
      final lookup = await InternetAddress(address).reverse();
      return lookup.host;
    } catch (_) {
      return null;
    }
  }

  static Future<Map<String, dynamic>> assessQuality(List<int> pingSamples) async {
    if (pingSamples.isEmpty) {
      return {
        'ping': 0,
        'jitter': 0,
        'packetLoss': 100,
        'stability': 0,
      };
    }
    final ping = pingSamples.reduce((a, b) => a + b) / pingSamples.length;
    double jitter = 0;
    if (pingSamples.length > 1) {
      final differences = <double>[];
      for (var i = 1; i < pingSamples.length; i++) {
        differences.add((pingSamples[i] - pingSamples[i - 1]).abs().toDouble());
      }
      jitter = differences.reduce((a, b) => a + b) / differences.length;
    }
    final losses = pingSamples.where((ms) => ms >= 2000).length;
    final packetLoss = (losses / pingSamples.length) * 100;
    final stability = ((200 - ping) / 200).clamp(0, 1) * 100;

    return {
      'ping': ping.round(),
      'jitter': jitter.round(),
      'packetLoss': packetLoss.round(),
      'stability': stability.round(),
    };
  }
}
