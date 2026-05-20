import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:portfolio/core/api_config.dart';

class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Map<String, dynamic>>> getWebsiteList(String path) async {
    final uri = Uri.parse('${ApiConfig.websiteBaseUrl}$path');
    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 15));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException('Request failed: ${response.statusCode}');
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! Map<String, dynamic>) {
      throw const ApiException('Invalid response format');
    }

    final data = decoded['data'];
    if (data is! Map<String, dynamic>) {
      return const [];
    }

    final lists = data['lists'];
    if (lists is! List) {
      return const [];
    }

    return lists
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }
}

class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}
