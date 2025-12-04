import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl;
  final Map<String, String> defaultHeaders;

  ApiClient({
    required this.baseUrl,
    Map<String, String>? defaultHeaders,
  }) : defaultHeaders = defaultHeaders ??
      {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  Uri _buildUri(String path, [Map<String, dynamic>? queryParameters]) {
    // path kiểu '/listings'
    return Uri.parse('$baseUrl$path').replace(
      queryParameters: queryParameters?.map(
            (key, value) => MapEntry(key, value.toString()),
      ),
    );
  }

  Future<Map<String, dynamic>> get(
      String path, {
        Map<String, dynamic>? queryParameters,
        Map<String, String>? headers,
      }) async {
    final uri = _buildUri(path, queryParameters);
    final response = await http.get(uri, headers: {
      ...defaultHeaders,
      if (headers != null) ...headers,
    });

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final body = response.body.isNotEmpty ? response.body : '{}';
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      } else {
        return {'data': decoded};
      }
    } else {
      throw Exception(
        'GET $path failed (${response.statusCode}): ${response.body}',
      );
    }
  }
}
