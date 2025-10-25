import 'package:flutter/material.dart';
import 'package:saletrack/models/userModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';


class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;
  bool _isLoggedIn = false;
  bool _isInitialized = false; // Add this flag

  // Fixed credentials for demo
  static const String FIXED_PHONE = '+966500000000';
  static const String FIXED_PASSWORD = 'password123';
  static const String FIXED_NAME = 'John Doe';

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  bool get isInitialized => _isInitialized; // Expose initialization state

  // Check if user is already logged in
  Future<void> checkLoginStatus() async {
    if (_isInitialized) return; // Prevent multiple initializations
    
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user_data');
      final isLoggedIn = prefs.getBool('is_logged_in') ?? false;

      print('Checking login status...');
      print('userJson: $userJson');
      print('isLoggedIn: $isLoggedIn');

      if (isLoggedIn && userJson != null) {
        _currentUser = UserModel.fromJson(json.decode(userJson));
        _isLoggedIn = true;
        print('User is logged in: ${_currentUser?.name}');
      } else {
        print('User is not logged in');
      }
    } catch (e) {
      debugPrint('Error checking login status: $e');
    }

    _isLoading = false;
    _isInitialized = true; // Mark as initialized
    notifyListeners();
  }

  // Login method
  Future<Map<String, dynamic>> login(String phoneNumber, String password) async {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    try {
      // Check credentials
      if (phoneNumber == FIXED_PHONE && password == FIXED_PASSWORD) {
        _currentUser = UserModel(
          phoneNumber: phoneNumber,
          password: password,
          name: FIXED_NAME,
        );

        // Save to SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_data', json.encode(_currentUser!.toJson()));
        await prefs.setBool('is_logged_in', true);

        print('Login successful, data saved to SharedPreferences');

        _isLoggedIn = true;
        _isLoading = false;
        notifyListeners();

        return {
          'success': true,
          'message': 'Login successful!',
        };
      } else {
        _isLoading = false;
        notifyListeners();

        return {
          'success': false,
          'message': 'Invalid phone number or password',
        };
      }
    } catch (e) {
      _isLoading = false;
      notifyListeners();

      return {
        'success': false,
        'message': 'An error occurred: $e',
      };
    }
  }

  // Logout method
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_data');
      await prefs.setBool('is_logged_in', false);

      print('User logged out, SharedPreferences cleared');

      _currentUser = null;
      _isLoggedIn = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error during logout: $e');
    }
  }
}