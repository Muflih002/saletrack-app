import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Row(
              children: [
                GlassContainer(
                  child: Row(
                    children: [
                      Icon(   Icons.add,
                        color: themeProvider.themeTextColor,
                      ),
                      Column(
                        children: [
                          Text(
                            'Create',
                            style: TextStyle(color: themeProvider.themeTextColor),
                          ),
                          Text(
                            'Customer',
                            style: TextStyle(color: themeProvider.themeTextColor),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                GlassContainer(
                  child: Text(
                    'Create Order',
                    style: TextStyle(color: themeProvider.themeTextColor),
                  ),
                ),
                GlassContainer(
                  child: Text(
                    'Create Customer',
                    style: TextStyle(color: themeProvider.themeTextColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
