import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = "http://192.168.0.6:8085";

  static Future<Map<String, dynamic>> register(
      String nama, String email, String password) async {
    try {
      print("Mengirim request ke $baseUrl/register.php ...");
      final res = await http.post(
        Uri.parse('$baseUrl/register.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'nama': nama,
          'email': email,
          'password': password,
        }),
      );

      print("Response status: ${res.statusCode}");
      print("Response body: ${res.body}");

      return jsonDecode(res.body);
    } catch (e) {
      print("Error saat register: $e");
      return {"success": false, "message": "Terjadi kesalahan koneksi"};
    }
  }

  static Future<Map<String, dynamic>> login(
      String email, String password) async {
    try {
      print("Mengirim request ke $baseUrl/login.php ...");
      final res = await http.post(
        Uri.parse('$baseUrl/login.php'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      print("Response status: ${res.statusCode}");
      print("Response body: ${res.body}");

      return jsonDecode(res.body);
    } catch (e) {
      print("Error saat login: $e");
      return {"success": false, "message": "Terjadi kesalahan koneksi"};
    }
  }
}