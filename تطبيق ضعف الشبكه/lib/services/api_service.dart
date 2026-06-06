import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:5000';

  static Future<String> _post(String path, Map<String, dynamic> payload) async {
    final uri = Uri.parse('$baseUrl$path');
    try {
      final response = await http
          .post(uri, headers: {'Content-Type': 'application/json'}, body: jsonEncode(payload))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body['message'] ?? body['result'] ?? 'تم التحليل بنجاح';
      }
      return 'الخادم لم يستجب. حاول مرة أخرى لاحقًا.';
    } catch (_) {
      return 'تعذر الوصول إلى الخدمة. يرجى التحقق من اتصال الإنترنت.';
    }
  }

  static Future<String> analyzeWeakness({
    required int download,
    required int upload,
    required int ping,
    required int jitter,
    required int packetLoss,
    required int stability,
  }) async {
    return await _post('/analyze', {
      'download': download,
      'upload': upload,
      'ping': ping,
      'jitter': jitter,
      'packetLoss': packetLoss,
      'stability': stability,
    });
  }

  static Future<String> suggestDns() async {
    return await _post('/dns', {'request': 'best_dns'});
  }

  static Future<String> analyzeGames({required int ping}) async {
    return await _post('/gaming', {'ping': ping});
  }

  static Future<String> bestRouterPlacement() async {
    return await _post('/router', {'request': 'placement'});
  }

  static Future<String> securityReview() async {
    return await _post('/security', {'request': 'review'});
  }
}
