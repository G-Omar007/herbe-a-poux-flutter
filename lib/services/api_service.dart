 import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../models/prediction_result.dart';

class ApiService {
  static const String _baseUrl = 'https://ragweed-backend.onrender.com';
  static const Duration _timeout = Duration(seconds: 30);

  static Future<PredictionResult> predictFromFile({
    required File imageFile,
    double? lat,
    double? lng,
  }) async {
    final uri = Uri.parse('$_baseUrl/classify');
    final req = http.MultipartRequest('POST', uri);

    req.files.add(await http.MultipartFile.fromPath(
      'file',
      imageFile.path,
      contentType: MediaType('image', 'jpeg'),
    ));

    if (lat != null) req.fields['lat'] = lat.toString();
    if (lng != null) req.fields['lng'] = lng.toString();

    final streamed = await req.send().timeout(_timeout);
    final response = await http.Response.fromStream(streamed);

    if (response.statusCode != 200) {
      throw Exception('Erreur serveur ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return PredictionResult.fromJson(json);
  }

  static Future<bool> healthCheck() async {
    try {
      final response = await http
          .get(Uri.parse('$_baseUrl/health'))
          .timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}