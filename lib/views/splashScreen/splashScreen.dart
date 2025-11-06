import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer; // store timer so it can be cancelled

  @override
  void initState() {
    super.initState();

    // Navigate to next screen after delay, but guard with mounted
    _timer = Timer(const Duration(seconds: 10), () {
      if (!mounted) return;
      Navigator.pushReplacement(context, CupertinoPageRoute(builder: (context) => NavBarScreen(),));
    });
  }

  @override
  void dispose() {
    // cancel timer to avoid callbacks after unmount
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);  
    return Scaffold(backgroundColor: Colors.transparent ,
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration:  BoxDecoration(
              gradient: themeProvider.themeGradientBGColor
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
            child: Image.asset(
              'assets/appLogo.png',
              width: 200, // Adjust size as needed
              color: themeProvider.themeTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
