import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saletrack/models/userModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AuthProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  UserModel? _currentUser;
  bool _isLoading = false;
  bool _isLoggedIn = false;
  bool _isInitialized = false;
  bool _obscurePassword = true;
  bool _rememberMe = false;

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  bool get isInitialized => _isInitialized;
  bool get obscurePassword => _obscurePassword;
  bool get rememberMe => _rememberMe;

  // UI state methods
  void toggleObscurePassword() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  void setRememberMe(bool value) {
    _rememberMe = value;
    notifyListeners();
  }

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Check if user is already logged in
  Future<void> checkLoginStatus() async {
    if (_isInitialized) return; // Prevent multiple initializations
    
    setLoading(true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user_data');
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

      debugPrint('Checking login status...');
      debugPrint('userJson: $userJson');
      debugPrint('isLoggedIn: $isLoggedIn');

      if (isLoggedIn && userJson != null) {
        _currentUser = UserModel.fromJson(json.decode(userJson));
        _isLoggedIn = true;
        debugPrint('User is logged in: ${_currentUser?.name}');
      } else {
        debugPrint('User is not logged in');
      }
    } catch (e) {
      debugPrint('Error checking login status: $e');
    }

    setLoading(false);
    _isInitialized = true;
    notifyListeners();
  }

  // Login method with Firebase
  Future<bool> attemptLogin(
    String email,
    String password,
    bool rememberMe,
    BuildContext context,
  ) async {
    setLoading(true);

    try {
      // Query Firestore for user with matching email
      QuerySnapshot querySnapshot = await _firestore
          .collection('USERS')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      // Check if user exists
      if (querySnapshot.docs.isEmpty) {
        setLoading(false);
        _showErrorSnackBar(context, 'Email not found!');
        return false;
      }

      // Get the user document
      DocumentSnapshot userDoc = querySnapshot.docs.first;
      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

      // Verify password
      String storedPassword = userData['password'] ?? '';
      
      if (storedPassword == password) {
        // Create user model from Firebase data
        _currentUser = UserModel(
          phoneNumber: userData['phoneNumber'] ?? '',
          password: password,
          name: userData['name'] ?? '',
        );

        // Save to SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_data', json.encode(_currentUser!.toJson()));
        await prefs.setBool('isLoggedIn', true);
        await prefs.setString('userEmail', email);
        await prefs.setString('userId', userDoc.id);
        
        // Save additional user data
        if (userData.containsKey('name')) {
          await prefs.setString('userName', userData['name']);
        }
        if (userData.containsKey('phoneNumber')) {
          await prefs.setString('userPhone', userData['phoneNumber']);
        }
        
        // Save remember me preference
        if (rememberMe) {
          await prefs.setBool('rememberMe', true);
        }

        debugPrint('Login successful, data saved to SharedPreferences');

        _isLoggedIn = true;
        _rememberMe = rememberMe;
        setLoading(false);

        return true;
      } else {
        // Password doesn't match
        setLoading(false);
        _showErrorSnackBar(context, 'Incorrect password!');
        return false;
      }
      
    } on FirebaseException catch (e) {
      setLoading(false);
      _showErrorSnackBar(context, 'Database error: ${e.message}');
      return false;
    } catch (e) {
      setLoading(false);
      _showErrorSnackBar(context, 'An error occurred. Please try again.');
      return false;
    }
  }

  // Logout method
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Check if remember me is enabled before clearing credentials
      bool shouldRemember = prefs.getBool('rememberMe') ?? false;
      
      // Clear session data
      await prefs.remove('user_data');
      await prefs.setBool('isLoggedIn', false);
      await prefs.remove('userId');
      
      // Only clear credentials if remember me is not enabled
      if (!shouldRemember) {
        await prefs.remove('userEmail');
        await prefs.remove('userPhone');
        await prefs.remove('userName');
        await prefs.remove('rememberMe');
      }

      debugPrint('User logged out, SharedPreferences cleared');

      _currentUser = null;
      _isLoggedIn = false;
      _rememberMe = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error during logout: $e');
    }
  }

  // Show error snackbar
  void _showErrorSnackBar(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(message),
              ),
            ],
          ),
          backgroundColor: Colors.red.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  // Show success snackbar
  void showSuccessSnackBar(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle_outline, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(message),
              ),
            ],
          ),
          backgroundColor: Colors.green.shade600,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }
}