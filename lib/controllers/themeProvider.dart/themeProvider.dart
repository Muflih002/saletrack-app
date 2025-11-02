import 'package:flutter/material.dart';
import 'package:saletrack/utils/themeColor.dart';

class ThemeProvider with ChangeNotifier {
  String _selectedTheme = 'Light Blue';
  
  String get selectedTheme => _selectedTheme;
  
  // Available theme names
  final List<String> themeNames = [
    'Light Blue',
    'Dark Blue',
    'Dark',
    'Light'
  ];
  
  bool get isDarkMode {
    return _selectedTheme.toLowerCase().contains('dark');
  }
  
  void setTheme(String themeName) {
    _selectedTheme = themeName;
    notifyListeners();
  }
  
  // Get theme index for UI selection
  int get selectedThemeIndex {
    return themeNames.indexOf(_selectedTheme);
  }


  Gradient get themeGradientBGColor {
    switch (_selectedTheme) {
      case 'Light Blue':
        return ThemeColors.blueRadialGradient;
        case 'Dark Blue':
        return ThemeColors.darkBlueRadialGradient;
      case 'Dark':
        return ThemeColors.darkRadialGradient;
      case 'Light':
        return ThemeColors.whiteGradient;
      default:
        return ThemeColors.blueRadialGradient;
    }
  }

  Color get themeTextColor {
    switch (_selectedTheme) {
      case 'Light Blue':
        return Colors.white;
        case 'Dark Blue':
        return Colors.white;
      case 'Dark':
        return Colors.white;
      case 'Light':
        return Colors.black87;
      default:
        return Colors.black87;
    }
  }



}