// lib/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;
  ApiService({required this.baseUrl});

  Future<List<double>> predict(List<Map<String, dynamic>> rows) async {
    final url = Uri.parse('$baseUrl/predict');
    final resp = await http.post(url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'rows': rows}));
    if (resp.statusCode == 200) {
      final data = jsonDecode(resp.body);
      // data['predictions'] is a list of probabilities
      return List<double>.from(data['predictions'].map((x) => x + 0.0));
    } else {
      throw Exception('Prediction failed: ${resp.statusCode} ${resp.body}');
    }
  }
}
