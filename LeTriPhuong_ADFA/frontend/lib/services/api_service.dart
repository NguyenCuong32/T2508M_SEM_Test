import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

/// Base class for the services that read lists from the backend.
class ApiService {
  ApiService({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      baseUrl = Uri.parse(baseUrl ?? apiBaseUrl);

  static const Duration _timeout = Duration(seconds: 10);

  final http.Client _client;
  final Uri baseUrl;

  Future<List<T>> getList<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    final response = await _client.get(baseUrl.resolve(path)).timeout(_timeout);
    if (response.statusCode != 200) {
      throw Exception('GET $path failed: HTTP ${response.statusCode}');
    }

    final items = jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    return [for (final item in items) fromJson(item as Map<String, dynamic>)];
  }
}
