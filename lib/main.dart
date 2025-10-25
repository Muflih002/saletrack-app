import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_ui_design/liquid_glass_ui.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/authProvider/authProvider.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
import 'package:saletrack/controllers/profileImagePickerController/profileImagePickerController.dart';
import 'package:saletrack/views/loginScreen/loginScreen.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:async';

import 'package:saletrack/views/productScreen/productScreen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ));
    });
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => NavbarScreenController()),
        ChangeNotifierProvider(create: (_) => ProfileImageProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),

      ],

      child: MaterialApp(
        title: 'Login App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'SF Pro',
          useMaterial3: true,
        ),
        home: const AuthWrapper(),
      ),
    );
  }
}

// ==================== Auth Wrapper ====================
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool _isChecking = true;

  @override
  void initState() {
    super.initState();
    _initializeAuth();
  }

  Future<void> _initializeAuth() async {
    // Small delay to ensure splash screen is visible
    await Future.delayed(const Duration(milliseconds: 300));
    
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    
    // Check login status
    await authProvider.checkLoginStatus();
    
    // Add minimum splash duration
    await Future.delayed(const Duration(milliseconds: 1000));
    
    if (mounted) {
      setState(() {
        _isChecking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isChecking) {
      return const SplashScreen();
    }

    return Consumer<AuthProvider>(
      builder: (context, authProvider, _) {
        if (authProvider.isLoggedIn) {
          return NavBarScreen();
        } else {
          return const LoginScreen();
        }
      },
    );
  }
}

// ==================== Splash Screen ====================


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Navigate to next screen after 3 seconds
    Timer(const Duration(seconds: 10), () {
      Navigator.pushReplacementNamed(context, '/dashboard');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.0, -0.5),
                radius: 1.5,
                colors: [
                  Color(0xFF1E3A8A),
                  Color.fromARGB(255, 23, 50, 123),
                  Color.fromARGB(255, 24, 44, 99),
                  Color(0xFF0F172A),
                ],
                stops: [0.0, 0.5, 0.7, 1.0],
              ),
            ),
          ),

          // Overlay gradient
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.05),
                    Colors.transparent,
                    Colors.black.withOpacity(0.1),
                  ],
                ),
              ),
            ),
          ),

          // Center content
          Center(
            child: DefaultTextStyle(
              style: const TextStyle(
                fontFamily: 'SF Pro',
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              child: AnimatedTextKit(
                animatedTexts: [
                  TypewriterAnimatedText(
                    'SaleTrack',
                    speed: const Duration(milliseconds: 100),
                    cursor: '|',
                  ),
                ],
                totalRepeatCount: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
