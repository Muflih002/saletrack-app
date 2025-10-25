import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
class NavbarScreenController with ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void setIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // Future<void> handleLogout(BuildContext context) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.remove('isLoggedIn');
  //   await prefs.remove('userPhone');
  //   await prefs.remove('userId');
    
  //   // Clear user data from provider
  //   context.read<UserProvider>().clearUserData();
    
  //   if (context.mounted) {
  //     Navigator.of(context).pushReplacement(
  //       MaterialPageRoute(builder: (context) => LoginScreen()),
  //     );
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Logged out successfully!'),
  //         duration: Duration(seconds: 2),
  //       ),
  //     );
  //   }
  // }
}
