import 'dart:async';

import 'package:internet_speed_test/internet_speed_test.dart';

class SpeedTestService {
  static final InternetSpeedTest _tester = InternetSpeedTest();

  static Future<void> startDownload({
    required void Function(double progress, double speed) onProgress,
    required void Function(double speed) onDone,
    required void Function(String message) onError,
  }) async {
    try {
      _tester.startDownload(
        onDone: (double transferRate, SpeedTestUnit unit) {
          onDone(unit == SpeedTestUnit.kbps ? transferRate / 1024 : transferRate);
        },
        onProgress: (double percent, double transferRate, SpeedTestUnit unit) {
          final speed = unit == SpeedTestUnit.kbps ? transferRate / 1024 : transferRate;
          onProgress(percent, speed);
        },
        onError: (String errorMessage, String speedTestError) {
          onError(errorMessage);
        },
      );
    } catch (e) {
      onError(e.toString());
    }
  }

  static Future<void> startUpload({
    required void Function(double progress, double speed) onProgress,
    required void Function(double speed) onDone,
    required void Function(String message) onError,
  }) async {
    try {
      _tester.startUpload(
        onDone: (double transferRate, SpeedTestUnit unit) {
          onDone(unit == SpeedTestUnit.kbps ? transferRate / 1024 : transferRate);
        },
        onProgress: (double percent, double transferRate, SpeedTestUnit unit) {
          final speed = unit == SpeedTestUnit.kbps ? transferRate / 1024 : transferRate;
          onProgress(percent, speed);
        },
        onError: (String errorMessage, String speedTestError) {
          onError(errorMessage);
        },
      );
    } catch (e) {
      onError(e.toString());
    }
  }
}
