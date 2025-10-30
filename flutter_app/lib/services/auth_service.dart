import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';

class AuthService {
  static const String baseUrl = 'http://localhost:5000/api';
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<User?> register(User user, String password) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(user.toRegistrationJson(password)), // Use the new method
    );

    if (response.statusCode == 201) {
      final userData = User.fromJson(jsonDecode(response.body));
      await _storage.write(key: 'token', value: userData.token);
      return userData;
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message']);
    }
  } catch (e) {
    rethrow;
  }
}
  Future<User?> login(String email, String password, String role) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
          'role': role,
        }),
      );

      if (response.statusCode == 200) {
        final userData = User.fromJson(jsonDecode(response.body));
        await _storage.write(key: 'token', value: userData.token);
        return userData;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message']);
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'token');
  }

  Future<void> logout() async {
    await _storage.delete(key: 'token');
  }

  Future<User?> getCurrentUser() async {
    try {
      final token = await getToken();
      if (token == null) return null;

      final response = await http.get(
        Uri.parse('$baseUrl/auth/me'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        return User.fromJson({
          ...jsonDecode(response.body),
          'token': token,
        });
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}