import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<void> login(String email, String password) async {
    _setLoading(true);
    _clearError();
    
    try {
      print('Starting login for email: $email');
      final request = LoginRequest(email: email, password: password);
      final response = await ApiService.login(request);
      
      print('Login response received: ${response.toJson()}');
      await ApiService.setToken(response.jwtToken);
      _user = User(
        id: response.userId.toString(),
        email: response.email,
        name: null,
        profileImage: null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      print('User set successfully: ${_user?.email}');
      notifyListeners();
    } catch (e) {
      print('Login error: $e');
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> signup(String username, String email, String password) async {
    _setLoading(true);
    _clearError();
    
    try {
      final request = SignupRequest(username: username, email: email, password: password);
      final response = await ApiService.signup(request);
      
      // For signup, we don't get a token immediately - user needs to verify email
      // So we don't set the user as authenticated yet
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    try {
      await ApiService.logout();
    } catch (e) {
      print('Error during logout: $e');
      // Even if logout fails, clear local state
    } finally {
      _user = null;
      notifyListeners();
    }
  }

  Future<void> checkAuthStatus() async {
    try {
      final token = await ApiService.getToken();
      if (token != null) {
        // TODO: Verify token with backend
        // For now, we'll assume token is valid if it exists
      } else {
        _user = null;
      }
    } catch (e) {
      print('Error checking auth status: $e');
      _user = null;
    }
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }
}
