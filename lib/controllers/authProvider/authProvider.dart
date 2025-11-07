// auth_provider.dart (replace old file)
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

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _isLoggedIn;
  bool get isInitialized => _isInitialized;

  void setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> checkLoginStatus() async {
    if (_isInitialized) return;
    setLoading(true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('user_data');
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

      if (isLoggedIn && userJson != null) {
        _currentUser = UserModel.fromJson(json.decode(userJson));
        _isLoggedIn = true;
      }
    } catch (e) {
      debugPrint('Error checking login: $e');
    }
    setLoading(false);
    _isInitialized = true;
    notifyListeners();
  }

  Future<bool> attemptLogin({
    required String email,
    required String password,
    required String userType,
    String? companyId,
    required BuildContext context,
  }) async {
    setLoading(true);

    try {
      if (userType == 'Owner') {
        return await _loginOwner(email, password, context);
      } else {
        if (companyId == null) {
          _showErrorSnackBar(context, 'Please select a company');
          setLoading(false);
          return false;
        }
        return await _loginStaff(email, password, companyId, context);
      }
    } catch (e) {
      _showErrorSnackBar(context, 'Login failed: $e');
      setLoading(false);
      return false;
    }
  }

  Future<bool> _loginOwner(String email, String password, BuildContext context) async {
    final query = await _firestore.collection('USERS').where('email', isEqualTo: email).limit(1).get();
    if (query.docs.isEmpty) {
      _showErrorSnackBar(context, 'Email not found');
      setLoading(false);
      return false;
    }

    final doc = query.docs.first;
    final data = doc.data();
    if (data['password'] != password) {
      _showErrorSnackBar(context, 'Incorrect password');
      setLoading(false);
      return false;
    }

    _currentUser = UserModel(
      id: doc.id,
      name: data['name'] ?? '',
      email: email,
      phoneNumber: data['phoneNumber'] ?? '',
      password: password,
      userType: 'Owner',
      companyId: doc.id,
      companyName: data['companyName'] ?? '', 
      companyPhone: data['companyPhone'] ?? '',

      companyEmail: data['companyEmail'] ?? '',
      companyAddress: data['companyAddress'] ?? '',
    );

    await _saveUserSession();
    _isLoggedIn = true;
    setLoading(false);
    return true;
  }

  Future<bool> _loginStaff(String email, String password, String companyId, BuildContext context) async {
    final doc = await _firestore.collection('USERS').doc(companyId).get();
    if (!doc.exists) {
      _showErrorSnackBar(context, 'Company not found');
      setLoading(false);
      return false;
    }

    final staffList = (doc.data()?['staff'] as List<dynamic>?) ?? [];
    final staff = staffList.cast<Map<String, dynamic>>().firstWhere(
      (s) => s['email']?.toString().toLowerCase() == email.toLowerCase(),
      orElse: () => <String, dynamic>{},
    );

    if (staff.isEmpty || staff['password'] != password) {
      _showErrorSnackBar(context, 'Invalid staff credentials');
      setLoading(false);
      return false;
    }

    final ownerData = doc.data()!;
    _currentUser = UserModel(
      id: staff['id'] ?? '',
      name: staff['name'] ?? '',
      email: email,
      phoneNumber: staff['phone'] ?? '',
      password: password,
      userType: 'Staff',
      companyId: companyId,
      companyName: ownerData['companyName'] ?? '',
      companyPhone: ownerData['companyPhone'] ?? '',
      companyEmail: ownerData['companyEmail'] ?? '',
      companyAddress: ownerData['companyAddress'] ?? '',
    );

    await _saveUserSession();
    _isLoggedIn = true;
    setLoading(false);
    return true;
  }

  Future<void> _saveUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_data', json.encode(_currentUser!.toJson()));
    

  await prefs.setString('userId', _currentUser!.id);
  await prefs.setString('userName', _currentUser!.name);
  await prefs.setString('userEmail', _currentUser!.email);
  await prefs.setString('userPhone', _currentUser!.phoneNumber);
  await prefs.setString('userType', _currentUser!.userType);
  await prefs.setString('companyId', _currentUser!.companyId);
  await prefs.setString('companyName', _currentUser!.companyName);
  await prefs.setString('companyPhone', _currentUser!.companyPhone);
  await prefs.setString('companyEmail', _currentUser!.companyEmail);
  await prefs.setString('companyAddress', _currentUser!.companyAddress);
  await prefs.setBool('isLoggedIn', true);
  print('User session saved for ${_currentUser!.name}');
  print(  'User data: ${_currentUser!.toJson()}');
  print('Logined companyId: ${_currentUser!.companyId}');
  
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_data');
    await prefs.remove('userId');
  await prefs.remove('userName');
  await prefs.remove('userEmail');
  await prefs.remove('userPhone');
  await prefs.remove('userType');
  await prefs.remove('companyId');
  await prefs.remove('companyName');
  await prefs.remove('companyPhone');
  await prefs.remove('companyPmail');
  await prefs.remove('companyAddress');
    await prefs.setBool('isLoggedIn', false);
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.red.shade600),
      );
    }
  }

  void showSuccessSnackBar(BuildContext context, String message) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), backgroundColor: Colors.green.shade600),
      );
    }
  }
}