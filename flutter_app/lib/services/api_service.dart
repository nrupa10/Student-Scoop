import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/notice_model.dart';
import '../models/user_model.dart';
import 'auth_service.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:5000/api';
  final AuthService _authService = AuthService();

  Future<http.Response> _authenticatedRequest(
    String method,
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    final token = await _authService.getToken();
    final url = Uri.parse('$baseUrl$endpoint');

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    switch (method) {
      case 'GET':
        return await http.get(url, headers: headers);
      case 'POST':
        return await http.post(
          url,
          headers: headers,
          body: jsonEncode(body),
        );
      case 'PUT':
        return await http.put(
          url,
          headers: headers,
          body: jsonEncode(body),
        );
      case 'DELETE':
        return await http.delete(url, headers: headers);
      default:
        throw Exception('Invalid HTTP method');
    }
  }

  // Notices
  Future<List<Notice>> getNotices() async {
    final response = await _authenticatedRequest('GET', '/notices');
    
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Notice.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load notices');
    }
  }

  Future<Notice> createNotice(Notice notice) async {
    final response = await _authenticatedRequest(
      'POST',
      '/notices',
      body: notice.toJson(),
    );

    if (response.statusCode == 201) {
      return Notice.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create notice');
    }
  }

  Future<Notice> updateNotice(String id, Notice notice) async {
    final response = await _authenticatedRequest(
      'PUT',
      '/notices/$id',
      body: notice.toJson(),
    );

    if (response.statusCode == 200) {
      return Notice.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to update notice');
    }
  }

  Future<void> deleteNotice(String id) async {
    final response = await _authenticatedRequest('DELETE', '/notices/$id');

    if (response.statusCode != 200) {
      throw Exception('Failed to delete notice');
    }
  }
}