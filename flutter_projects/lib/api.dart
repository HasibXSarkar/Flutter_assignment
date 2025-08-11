import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'
    show kIsWeb, defaultTargetPlatform, TargetPlatform;

String getBaseUrl() {
  if (kIsWeb) {
    return 'http://127.0.0.1:8000'; // Browser
  }
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return 'http://10.0.2.2:8000'; // Android emulator
    default:
      return 'http://127.0.0.1:8000'; // iOS sim / desktop
  }
}

final String baseUrl = getBaseUrl();
Future<void> registerApi({
  required String email,
  required String password,
}) async {
  final res = await http.post(
    Uri.parse('$baseUrl/api/auth/register/'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'email': email, 'password': password}),
  );
  if (res.statusCode < 200 || res.statusCode >= 300) {
    throw Exception('Registration failed: ${res.statusCode} ${res.body}');
  }
}

Future<String> loginApi({
  required String email,
  required String password,
}) async {
  final res = await http.post(
    Uri.parse('$baseUrl/api/auth/login/'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'email': email, 'password': password}),
  );
  if (res.statusCode == 200) {
    final data = jsonDecode(res.body);
    return data['access'];
  }
  throw Exception('Login failed: ${res.statusCode} ${res.body}');
}
