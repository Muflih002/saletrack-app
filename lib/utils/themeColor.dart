import 'package:flutter/material.dart';

class ThemeColors  {

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4A90E2), // Primary blue
      Color(0xFF357ABD), // Darker blue
    ],
  );
static  RadialGradient blueRadialGradient = RadialGradient(
  center: Alignment(0.0, -0.5),
  radius: 1.5,
  colors: [
    
    Color.fromARGB(255, 97, 184, 255).withOpacity(0.4),
   Color(0xFF42A5F5).withOpacity(0.5), // Royal blue
  Color(0xFF42A5F5).withOpacity(0.45), // Light blue
Color.fromARGB(255, 108, 185, 248).withOpacity(0.5),
  ],
  stops: [0.0, 0.5, 0.7, 1.0],
);
static  RadialGradient darkBlueRadialGradient = RadialGradient(
  center: Alignment(0.0, -0.5),
  radius: 1.5,
  colors: [
    
    Color(0xFF1E3A8A),
                  Color.fromARGB(255, 23, 50, 123),
                  Color.fromARGB(255, 24, 44, 99),
                  Color(0xFF0F172A),
  ],
  stops: [0.0, 0.5, 0.7, 1.0],
);
static  RadialGradient darkRadialGradient = RadialGradient(
  center: Alignment(0.0, -0.5),
  radius: 1.5,
  colors: [
    
    Color.fromARGB(255, 0, 0, 0),
    Color.fromARGB(255, 0, 0, 0),
    Color.fromARGB(255, 0, 0, 0),
    Color.fromARGB(255, 0, 0, 0),
  ],
  stops: [0.0, 0.5, 0.7, 1.0],
);

static const LinearGradient whiteGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xffffffff), // Light blue
      Color(0xffffffff), // Blue
    ],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF64B5F6), // Light blue
      Color(0xFF2196F3), // Blue
    ],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF81C784), // Light green
      Color(0xFF4CAF50), // Green
    ],
  );




  static const lightThemeTextColor=Color.fromARGB(255, 0, 0, 0);
  static const darkThemeTextColor=Color.fromARGB(255, 255, 255, 255);
}