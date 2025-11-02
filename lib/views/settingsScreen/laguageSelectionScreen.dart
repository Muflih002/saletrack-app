import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomLoadingAnimation extends StatelessWidget {
  const CustomLoadingAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingAnimationWidget.staggeredDotsWave(
      color: Theme.of(context).colorScheme.primary,
      size: 100,
    );
  }
}

class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: true,
     
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      //   leading: IconButton(
      //     icon: Icon(
      //       Icons.arrow_back,
      //       color: themeProvider.themeTextColor,
      //     ),
      //     onPressed: () => Navigator.of(context).pop(),
      //   ),
      //   title: Text(
      //     languageProvider.translate('select_language'),
      //     style: TextStyle(
      //       color: themeProvider.themeTextColor,
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      //   centerTitle: true,
      // ),
      body: Container(
        decoration: BoxDecoration(
          gradient: themeProvider.themeGradientBGColor,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                GlassContainer(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        child: Icon(
                          Icons.arrow_back,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      Text(
                        languageProvider.translate('select_language'),
                        style: TextStyle(
                          color: themeProvider.themeTextColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 20),
                    ],
                  ),
                ),
                SizedBox(height: 16,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header Section
                      GlassContainer(padding: EdgeInsets.all(24),
                        // padding: EdgeInsets.all(24),
                        // decoration: BoxDecoration(
                        //   // gradient: LinearGradient(
                        //   //   colors: [
                        //   //     Colors.deepPurple.withOpacity(0.1),
                        //   //     Colors.blue.withOpacity(0.05),
                        //   //   ],
                        //   //   begin: Alignment.topLeft,
                        //   //   end: Alignment.bottomRight,
                        //   // ),
                        //   borderRadius: BorderRadius.circular(20),
                        // ),
                        child: Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.language,
                                size: 64,
                                color: Colors.blue,
                              ),
                              SizedBox(height: 16),
                              Text(
                                languageProvider.isArabic
                                    ? 'اختر لغتك المفضلة'
                                    : 'Choose Your Preferred Language',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: themeProvider.themeTextColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 8),
                              Text(
                                languageProvider.isArabic
                                    ? 'يمكنك تغيير اللغة في أي وقت من الإعدادات'
                                    : 'You can change the language anytime from settings',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: themeProvider.themeTextColor.withOpacity(
                                    0.6,
                                  ),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                
                      SizedBox(height: 32),
                
                      // Language Options
                      _LanguageOptionCard(
                        languageCode: 'en',
                        languageName: 'English',
                        nativeName: 'English',
                        flag: '🇬🇧',
                        isSelected: languageProvider.currentLanguage == 'en',
                        onTap: () => _changeLanguage(context, 'en'),
                      ),
                
                      SizedBox(height: 16),
                
                      _LanguageOptionCard(
                        languageCode: 'ar',
                        languageName: 'Arabic',
                        nativeName: 'العربية',
                        flag: '🇸🇦',
                        isSelected: languageProvider.currentLanguage == 'ar',
                        onTap: () => _changeLanguage(context, 'ar'),
                      ),
                
                      Spacer(),
                
                      // Info text
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.blue.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: Colors.blue,
                              size: 20,
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                languageProvider.isArabic
                                    ? 'سيتم تطبيق اللغة على جميع أجزاء التطبيق'
                                    : 'Language will be applied throughout the app',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: themeProvider.themeTextColor
                                      .withOpacity(0.7),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _changeLanguage(BuildContext context, String languageCode) async {
    final languageProvider = Provider.of<LanguageProvider>(
      context,
      listen: false,
    );
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    // Show loading indicator
    // showDialog(
    //   context: context,
    //   barrierDismissible: false,
    //   builder: (context) => Center(
    //     child: Container(
    //       padding: EdgeInsets.all(24),
    //       decoration: BoxDecoration(
    //         color: Colors.black,
    //         borderRadius: BorderRadius.circular(16),
    //       ),
    //       child: Column(
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //           CircularProgressIndicator(
    //             valueColor: AlwaysStoppedAnimation<Color>(themeProvider.themeTextColor),
    //           ),
    //           SizedBox(height: 16),
    //           Text(
    //             languageCode == 'ar' ? 'جاري التحميل...' : 'Loading...',
    //             style: TextStyle(fontSize: 17,
    //               color: themeProvider.themeTextColor,
    //               fontWeight: FontWeight.w500,
    //             ),
    //           ),
    //         ],
    //       ),
    //     ),
    //   ),
    // );
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Center(child: CustomLoadingAnimation()),
    );

    // Change language
    await languageProvider.setLanguage(languageCode);

    // Wait a bit for animation
    await Future.delayed(Duration(milliseconds: 500));

    // Close loading dialog
    Navigator.of(context).pop();

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                languageCode == 'en'
                    ? 'Language changed to English'
                    : 'تم تغيير اللغة إلى العربية',
                style: TextStyle(
                  fontFamily: languageCode == 'ar' ? 'Arial' : null,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: Duration(seconds: 2),
        margin: EdgeInsets.all(16),
      ),
    );
  }
}

class _LanguageOptionCard extends StatelessWidget {
  final String languageCode;
  final String languageName;
  final String nativeName;
  final String flag;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOptionCard({
    required this.languageCode,
    required this.languageName,
    required this.nativeName,
    required this.flag,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: GlassContainer(padding: EdgeInsets.zero,borderRadius: 15,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.blue.withOpacity(0.15)
                : themeProvider.themeTextColor.withOpacity(0.0),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color:  themeProvider.themeTextColor.withOpacity(0.2),
              width:  0.0,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.3),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            children: [
              // Flag
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white
                      : themeProvider.themeTextColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(child: Text(flag, style: TextStyle(fontSize: 32))),
              ),
        
              SizedBox(width: 16),
        
              // Language info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isSelected
                            ? Colors.blue
                            : themeProvider.themeTextColor,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      nativeName,
                      style: TextStyle(
                        fontSize: 14,
                        color: themeProvider.themeTextColor.withOpacity(0.6),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
        
              // Check icon
              AnimatedScale(
                scale: isSelected ? 1.0 : 0.0,
                duration: Duration(milliseconds: 300),
                curve: Curves.elasticOut,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: Colors.white, size: 24),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Alternative: Simple Dialog Version (for quick access)
void showLanguageDialogQuick(BuildContext context) {
  final languageProvider = Provider.of<LanguageProvider>(
    context,
    listen: false,
  );

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.language, color: Colors.deepPurple),
            SizedBox(width: 10),
            Text(
              languageProvider.translate('select_language'),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple[700],
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOptionSimple(
              languageCode: 'en',
              languageName: 'English',
              flag: '🇬🇧',
              isSelected: languageProvider.currentLanguage == 'en',
            ),
            SizedBox(height: 10),
            _LanguageOptionSimple(
              languageCode: 'ar',
              languageName: 'العربية',
              flag: '🇸🇦',
              isSelected: languageProvider.currentLanguage == 'ar',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(foregroundColor: Colors.deepPurple),
            child: Text(
              languageProvider.translate('cancel'),
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      );
    },
  );
}

class _LanguageOptionSimple extends StatelessWidget {
  final String languageCode;
  final String languageName;
  final String flag;
  final bool isSelected;

  const _LanguageOptionSimple({
    required this.languageCode,
    required this.languageName,
    required this.flag,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        final languageProvider = Provider.of<LanguageProvider>(
          context,
          listen: false,
        );
        await languageProvider.setLanguage(languageCode);
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              languageCode == 'en'
                  ? 'Language set to English'
                  : 'تم تعيين اللغة إلى العربية',
              style: TextStyle(
                fontFamily: languageCode == 'ar' ? 'Arial' : null,
              ),
            ),
            backgroundColor: Colors.deepPurple,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            duration: Duration(seconds: 2),
          ),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.deepPurple.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: TextStyle(fontSize: 32)),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                languageName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? Colors.deepPurple : Colors.black87,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: Colors.deepPurple, size: 24),
          ],
        ),
      ),
    );
  }
}
