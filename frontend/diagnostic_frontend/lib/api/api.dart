import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "http://127.0.0.1:5000";

  static Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  // ------------------------------
  // GLOBAL HEADERS
  // ------------------------------
  static Future<Map<String, String>> _headers() async {
    String? token = await getToken();
    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  // ------------------------------
  // GET Request with Error Handling
  // ------------------------------
  static Future<http.Response> get(String endpoint) async {
    try {
      final headers = await _headers();
      final res = await http.get(
        Uri.parse("$baseUrl$endpoint"),
        headers: headers,
      );

      _checkAuth(res);
      return res;
    } catch (e) {
      throw Exception("API GET error: $e");
    }
  }

  // ------------------------------
  // POST Request with Error Handling
  // ------------------------------
  static Future<http.Response> post(String endpoint, String body) async {
    try {
      final headers = await _headers();
      final res = await http.post(
        Uri.parse("$baseUrl$endpoint"),
        headers: headers,
        body: body,
      );

      _checkAuth(res);
      return res;
    } catch (e) {
      throw Exception("API POST error: $e");
    }
  }

  // ------------------------------
  // AUTH CHECK
  // ------------------------------
  static void _checkAuth(http.Response res) async {
    if (res.statusCode == 401) {
      // Token expired → Logout
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.remove("token");
    }
  }
}
