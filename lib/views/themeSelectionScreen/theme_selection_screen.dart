import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/utils/themeColor.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class ThemeSelectionScreen extends StatelessWidget {
  // Dummy colors for display only
  final List<Gradient> dummyColors = [
    ThemeColors.blueRadialGradient,
    ThemeColors.darkBlueRadialGradient,
    ThemeColors.darkRadialGradient,
    ThemeColors.whiteGradient,
  ];

 ThemeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
    backgroundColor: Colors.transparent,
      body: Container(decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassContainer(
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween  ,
                    children: [
                      InkWell(onTap: () => Navigator.of(context).pop(),
                        child: Icon(Icons.keyboard_arrow_left,
                          color: themeProvider.themeTextColor,
                          size: 30,
                        ),
                      ),    
                      Text(
                        'Choose Your Theme',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      SizedBox(width: 20,)
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Current: ${themeProvider.selectedTheme}',
                  style: TextStyle(
                    fontSize: 16,
                    color: themeProvider.themeTextColor,
                  ),
                ),SizedBox(height: 8),
                // SizedBox(height: 24),
                
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      mainAxisExtent: 300,
                    ),
                    itemCount: themeProvider.themeNames.length,
                    itemBuilder: (context, index) {
                      final themeName = themeProvider.themeNames[index];
                      final dummyColor = dummyColors[index];
                      final isSelected = themeProvider.selectedThemeIndex == index;
                    
                      return GestureDetector(
                        onTap: () {
                          themeProvider.setTheme(themeName);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            gradient:dummyColor ,
                            // color: dummyColor.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color:  Colors.grey.withOpacity(0.3),
                              width: isSelected ? 3 : 1,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        gradient: dummyColor,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    SizedBox(height: 12),
                                    Text(
                                      themeName,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              
                              if (isSelected)
                                Positioned(
                                  top: 8,
                                  right: 8,
                                  child: Container(
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      gradient: dummyColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check,
                                      color: themeName == 'Light Blue'
                                          ? Colors.white
                                          : themeName == 'Dark Blue'
                                              ? Colors.white
                                              : themeName == 'Dark'
                                                  ? Colors.white
                                                  : Colors.black    ,
                                      size: 20,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}