import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../models/document.dart';
import '../models/chat.dart';
import 'simple_storage.dart';

class ApiService {
  static const String baseUrl = 'http://10.128.156.106:3000';
  static const String pythonBaseUrl = 'http://10.128.156.106:8000';
  
  static String? _token;
  
  static Future<void> setToken(String token) async {
    _token = token;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
    } catch (e) {
      print('Error setting token in SharedPreferences: $e, using fallback storage');
      await SimpleStorage.setString('auth_token', token);
    }
  }
  
  static Future<String?> getToken() async {
    if (_token != null) return _token;
    try {
      final prefs = await SharedPreferences.getInstance();
      _token = prefs.getString('auth_token');
      return _token;
    } catch (e) {
      print('Error getting token from SharedPreferences: $e, trying fallback storage');
      _token = await SimpleStorage.getString('auth_token');
      return _token;
    }
  }
  
  static Future<void> clearToken() async {
    _token = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
    } catch (e) {
      print('Error clearing token from SharedPreferences: $e, using fallback storage');
      await SimpleStorage.remove('auth_token');
    }
  }
  
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    if (_token != null) 'Authorization': 'Bearer $_token',
  };
  

  // Auth endpoints
  static Future<AuthResponse> login(LoginRequest request) async {
    print('Making login request to: $baseUrl/auth/signin');
    print('Request body: ${jsonEncode({
      'email': request.email,
      'password': request.password,
      'auth_type': 'Credentials',
    })}');
    
    final response = await http.post(
      Uri.parse('$baseUrl/auth/signin'),
      headers: _headers,
      body: jsonEncode({
        'email': request.email,
        'password': request.password,
        'auth_type': 'Credentials',
      }),
    );
    
    print('Login response status: ${response.statusCode}');
    print('Login response body: ${response.body}');
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return AuthResponse.fromJson(data);
    } else {
      final errorData = jsonDecode(response.body);
      throw Exception('Login failed: ${errorData['message'] ?? response.body}');
    }
  }
  
  static Future<AuthResponse> signup(SignupRequest request) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/signup'),
      headers: _headers,
      body: jsonEncode({
        'username': request.username,
        'email': request.email,
        'password': request.password,
        'auth_type': 'Credentials',
      }),
    );
    
    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      return AuthResponse.fromJson(data);
    } else {
      final errorData = jsonDecode(response.body);
      throw Exception('Signup failed: ${errorData['message'] ?? response.body}');
    }
  }
  
  static Future<void> logout() async {
    try {
      // Call backend logout endpoint to invalidate session
      final response = await http.get(
        Uri.parse('$baseUrl/auth/logout'),
        headers: _headers,
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('Logout successful: ${data['message']}');
      } else {
        print('Logout response: ${response.statusCode}');
      }
    } catch (e) {
      print('Error calling logout endpoint: $e');
      // Continue with local logout even if backend call fails
    } finally {
      // Always clear local token
      await clearToken();
    }
  }
  
  // Document endpoints
  static Future<DocumentListResponse> getDocuments() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/user/documents'),
      headers: _headers,
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return DocumentListResponse.fromJson(data);
    } else {
      throw Exception('Failed to fetch documents: ${response.body}');
    }
  }
  
  // Chat endpoints
  static Future<ChatResponse> sendQuery(QueryRequest request) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/user/query'),
      headers: _headers,
      body: jsonEncode(request.toJson()),
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print('Raw response data: $data');
      
      // Handle different response formats
      if (data['results'] is Map<String, dynamic>) {
        final results = data['results'] as Map<String, dynamic>;
        
        // Check if answer is a list of strings (Python backend format)
        if (results['answer'] is List && results['answer'].isNotEmpty && results['answer'][0] is String) {
          final answerStrings = results['answer'] as List<String>;
          return ChatResponse(
            status: results['status'] ?? 'success',
            answer: answerStrings.map((answer) => ChatAnswer(
              name: 'Response',
              description: answer,
              sources: [],
            )).toList(),
            sources: [],
          );
        } else {
          // Standard ChatResponse format
          return ChatResponse.fromJson(results);
        }
      } else if (data['results'] is String) {
        // Handle string response from Python backend
        return ChatResponse(
          status: 'success',
          answer: [ChatAnswer(
            name: 'Response',
            description: data['results'],
            sources: [],
          )],
          sources: [],
        );
      } else {
        throw Exception('Unexpected response format: ${data['results'].runtimeType}');
      }
    } else {
      throw Exception('Query failed: ${response.body}');
    }
  }
}
