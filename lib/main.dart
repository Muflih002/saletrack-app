import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_ui_design/liquid_glass_ui.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/authProvider/authProvider.dart';
import 'package:saletrack/controllers/customerController/customerProvider.dart';
import 'package:saletrack/controllers/customerController/editSalesOrderProvider.dart';
import 'package:saletrack/controllers/customerController/saleOrderProvider.dart';
import 'package:saletrack/controllers/customerController/saleReturnProvider.dart';
import 'package:saletrack/controllers/customerController/salesProvider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
import 'package:saletrack/controllers/profileImagePickerController/profileImagePickerController.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/editPurchaseOrderProvider.dart';
import 'package:saletrack/controllers/vendorController/purchaseOrderProvider.dart';
import 'package:saletrack/controllers/vendorController/purchaseReturnProvider.dart';
import 'package:saletrack/controllers/vendorController/purchasesProvider.dart';
import 'package:saletrack/controllers/vendorController/vendorProvider.dart';
import 'package:saletrack/views/categoryScreen.dart/addCategoryScreen.dart';
import 'package:saletrack/views/loginScreen/loginScreen.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:async';

import 'package:saletrack/views/productScreen/productScreen.dart';
import 'package:saletrack/views/splashScreen/splashScreen.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
         ChangeNotifierProvider(create: (_) => NavbarScreenController()),
        ChangeNotifierProvider(create: (_) => ProfileImageProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => VendorProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
        ChangeNotifierProvider(create: (_) => AddPurchaseOrderProvider()),
        ChangeNotifierProvider(create: (_) => EditPurchaseOrderProvider()),
        ChangeNotifierProvider(create: (_) => PurchaseProvider()),
        ChangeNotifierProvider(create: (_) => PurchaseReturnProvider()),
        ChangeNotifierProvider(create: (_) => CustomerProvider()),
        ChangeNotifierProvider(create: (_) => AddSaleOrderProvider()),
        ChangeNotifierProvider(create: (_) => EditSaleOrderProvider()),
        ChangeNotifierProvider(create: (_) => SaleProvider()),
        ChangeNotifierProvider(create: (_) => SaleReturnProvider()),








      ],

      child: Consumer<LanguageProvider>(
        builder: (context,languageProvider,child) {
          return MaterialApp(
            title: 'Login App',
            debugShowCheckedModeBanner: false,
             locale: Locale(languageProvider.currentLanguage),
              builder: (context, child) {
                return Directionality(
                  textDirection: languageProvider.isArabic 
                    ? TextDirection.rtl 
                    : TextDirection.ltr,
                  child: child!,
                );
              },
              theme: ThemeData(
                primarySwatch: Colors.deepPurple,
                fontFamily: languageProvider.isArabic ? 'Arial' : 'SF Pro',
              ),
            home: const AuthWrapper(),
          );
        }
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
    final themeProvider=Provider.of<ThemeProvider>(context);
        WidgetsBinding.instance.addPostFrameCallback((_) {
      SystemChrome.setSystemUIOverlayStyle( SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness:themeProvider.selectedTheme=='Light'?Brightness.dark: Brightness.light,
      ));
    });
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

