// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// class AuthService {
//   String baseUrl = 'https://signup-login-8817.onrender.com/api/auth';
//   Future<bool> register(String username, String email, String password) async {
//     final url = Uri.parse('$baseUrl/register/');
//     final response = await http.post(url, body: {
//       'username': username,
//       'email': email,
//       'password': password,
//     });
//
//     return response.statusCode == 201;
//   }
//
//   Future<bool> login(String username, String password) async {
//     final url = Uri.parse('$baseUrl/login/');
//     final response = await http.post(url, body: {
//       'username': username,
//       'password': password,
//     });
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString('access', data['access']);
//       await prefs.setString('refresh', data['refresh']);
//       return true;
//     } else {
//       return false;
//     }
//   }
//
//   Future<void> logout() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();
//   }
// }
