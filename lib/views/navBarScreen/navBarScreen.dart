import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:liquid_glass_ui_design/liquid_glass_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/authProvider/authProvider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
import 'package:saletrack/controllers/profileImagePickerController/profileImagePickerController.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/utils/themeColor.dart';
import 'package:saletrack/views/customersScreen/customersScreen.dart';
import 'package:saletrack/views/homeScreen/homeScreen.dart';
import 'package:saletrack/views/navBarScreen/widgets/profileImgPicker.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';
import 'package:saletrack/views/reportScreen/reportScreen.dart';
import 'package:saletrack/views/settingsScreen/settingsScreen.dart';
import 'package:saletrack/views/loginScreen/loginScreen.dart';
import 'package:saletrack/views/vendorScreen/vendorListScreen.dart';

class NavBarScreen extends StatelessWidget {
  NavBarScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _screens = [
    HomeScreen(),
    CustomersScreen(),
    VendorsListScreen(),
    ProductsScreen(),
    ReportScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return Consumer2<NavbarScreenController, AuthProvider>(
      builder: (context, navbarProvider, authProvider, _) {
        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: Colors.transparent,
          extendBodyBehindAppBar: true,
          extendBody: true,
          drawer: Drawer(
            backgroundColor: Colors.transparent,
            child: SafeArea(
              child: GlassContainer(
                blurStrength: 10,
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(16),
                borderRadius: 24,
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: authProvider.isLoading
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: themeProvider.themeTextColor,
                                    ),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(height: 40),
                                      ProfileImagePicker(),
                                      const SizedBox(height: 20),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          GlassContainer(
                                            margin: EdgeInsets.zero,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 20,
                                              vertical: 12,
                                            ),
                                            borderRadius: 20,
                                            surfaceOpacity: 0.15,
                                            child: Center(
                                              child: Text(
                                                'Logged in as',
                                                style: TextStyle(
                                                  fontFamily: 'SF Pro',
                                                  color: themeProvider
                                                      .themeTextColor
                                                      .withOpacity(0.9),
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        'User',
                                        style: TextStyle(
                                          fontFamily: 'SF Pro',
                                          fontSize: 28,
                                          fontWeight: FontWeight.w700,
                                          color: themeProvider.themeTextColor,
                                        ),
                                      ),
                                      const SizedBox(height: 12),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.email_outlined,
                                            color: themeProvider.themeTextColor
                                                .withOpacity(0.8),
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Flexible(
                                            child: Text(
                                              'user@gmail.com',
                                              style: TextStyle(
                                                fontFamily: 'SF Pro',
                                                color: themeProvider
                                                    .themeTextColor
                                                    .withOpacity(0.8),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.phone_outlined,
                                            color: themeProvider.themeTextColor
                                                .withOpacity(0.8),
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            '+966 000-000-0000',
                                            style: TextStyle(
                                              fontFamily: 'SF Pro',
                                              color: themeProvider
                                                  .themeTextColor
                                                  .withOpacity(0.8),
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 24),
                                    ],
                                  ),
                          ),

                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //     children: [
                          //     Text(
                          //       navbarProvider.isDarkMode == false ? 'Light Mode' : 'Dark Mode',
                          //       style: TextStyle(
                          //       fontFamily: 'SF Pro',
                          //       fontSize: 16,
                          //       color: themeProvider.themeTextColor,
                          //       ),
                          //     ),
                          //     const SizedBox(width: 8),
                          //     GestureDetector(
                          //       onTap: () => navbarProvider.toggleDarkMode(),
                          //       child: LiquidGlassEffect(
                          //       borderRadius: 20,
                          //       blurStrength: 10,
                          //       surfaceOpacity: 0.1,
                          //       padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                          //       child: Container(
                          //         width: 52,
                          //         height: 28,
                          //         decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(14),
                          //         // color: navbarProvider.isDarkMode
                          //         //   ? Colors.blue.withOpacity(0.3)
                          //         //   : Colors.white.withOpacity(0.1),
                          //         ),
                          //         child: Stack(
                          //         children: [
                          //           AnimatedAlign(
                          //           duration: const Duration(milliseconds: 200),
                          //           alignment: navbarProvider.isDarkMode
                          //             ? Alignment.centerRight
                          //             : Alignment.centerLeft,
                          //           child: Container(
                          //             width: 24,
                          //             height: 24,
                          //             margin: const EdgeInsets.symmetric(horizontal: 2),
                          //             decoration: BoxDecoration(
                          //             shape: BoxShape.circle,
                          //             // color: Colors.white.withOpacity(0.9),
                          //             boxShadow: [
                          //               if (!navbarProvider.isDarkMode)
                          //               BoxShadow(
                          //                 color: Colors.yellow.withOpacity(0.3),
                          //                 blurRadius: 8,
                          //                 spreadRadius: 2,
                          //               )
                          //             ],
                          //             ),
                          //             // show sun icon for light mode, moon icon for dark mode
                          //             child: GlassContainer(padding: EdgeInsets.all(0),margin: EdgeInsets.all(0),
                          //               child: Center(
                          //               child: Icon(
                          //                 navbarProvider.isDarkMode ? Icons.dark_mode : Icons.wb_sunny,
                          //                 size: 18,
                          //                 color: navbarProvider.isDarkMode ? Colors.yellow[600] : Colors.orange[700],
                          //               ),
                          //               ),
                          //             ),
                          //           ),
                          //           ),
                          //         ],
                          //         ),
                          //       ),
                          //       ),
                          //     ),],
                          // ),
                          Divider(
                            height: 32,
                            thickness: 1,
                            color: themeProvider.themeTextColor.withOpacity(
                              0.2,
                            ),
                          ),
                          Column(
                            children: [
                              Text(
                                'Company Name',
                                style: TextStyle(
                                  fontFamily: 'SF Pro',
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: themeProvider.themeTextColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Company Address',
                                style: TextStyle(
                                  fontFamily: 'SF Pro',
                                  fontSize: 16,
                                  color: themeProvider.themeTextColor
                                      .withOpacity(0.8),
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.phone,
                                    color: themeProvider.themeTextColor
                                        .withOpacity(0.9),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '+1 000-000-0000',
                                    style: TextStyle(
                                      fontFamily: 'SF Pro',
                                      fontSize: 16,
                                      color: themeProvider.themeTextColor
                                          .withOpacity(0.9),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                "GST No: ${'00XXXXXX000XXXX'}",
                                style: TextStyle(
                                  fontFamily: 'SF Pro',
                                  fontSize: 16,
                                  color: themeProvider.themeTextColor
                                      .withOpacity(0.8),
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.email,
                                    color: themeProvider.themeTextColor
                                        .withOpacity(0.9),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                    child: Text(
                                      'contact@example.com',
                                      style: TextStyle(
                                        fontFamily: 'SF Pro',
                                        fontSize: 16,
                                        color: themeProvider.themeTextColor
                                            .withOpacity(0.9),
                                        fontWeight: FontWeight.w600,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Divider(
                          color: themeProvider.themeTextColor.withOpacity(0.2),
                        ),
                        ListTile(
                          leading: Icon(Icons.logout, color: Colors.red[300]),
                          title: Text(
                            'Logout',
                            style: TextStyle(
                              fontFamily: 'SF Pro',
                              fontWeight: FontWeight.w600,
                              color: themeProvider.themeTextColor,
                            ),
                          ),
                          onTap: () async {
                            // close drawer first
                            Navigator.of(context).pop();
                            await authProvider.logout();
                            if (!context.mounted) return;
                            // navigate to login and clear navigation stack
                            Navigator.of(context).pushAndRemoveUntil(
                              CupertinoPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                              (route) => false,
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Consumer2<NavbarScreenController, ThemeProvider>(
  builder: (context, navbarProvider, themeProvider, _) {
    return   Container(padding: EdgeInsets.symmetric(horizontal: 8),
      margin: const EdgeInsets.only(left: 12, right: 12,bottom:10,top: 10),
      decoration: BoxDecoration(color: themeProvider.selectedTheme=='Light'?Colors.white: Colors.black.withOpacity(0.1), border: Border.all(color: themeProvider.themeTextColor.withOpacity(0.1)),
        borderRadius: BorderRadius.circular(100),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.05),
        //     blurRadius: 20,
        //     offset: const Offset(0, 0),
        //   ),
        // ],
      ),
      child: SizedBox(height: 61,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(
              context,
              icon: LucideIcons.house,
              label: Provider.of<LanguageProvider>(
                context,
              ).translate('home'),
              index: 0,
              isSelected: navbarProvider.selectedIndex == 0,
              onTap: () => navbarProvider.setIndex(0),
            ),
            _buildNavItem(
              context,
              icon: LucideIcons.users,
              label: Provider.of<LanguageProvider>(
                context,
              ).translate('customers'),
              index: 1,
              isSelected: navbarProvider.selectedIndex == 1,
              onTap: () => navbarProvider.setIndex(1),
            ),_buildNavItem(
              context,
              icon: LucideIcons.store,
              label: Provider.of<LanguageProvider>(
                context,
              ).translate('vendors'),
              index: 2,
              isSelected: navbarProvider.selectedIndex == 2,
              onTap: () => navbarProvider.setIndex(2),
            ),
            _buildNavItem(
              context,
              icon: LucideIcons.box,
              label: Provider.of<LanguageProvider>(
                context,
              ).translate('products'),
              index: 3,
              isSelected: navbarProvider.selectedIndex == 3,
              onTap: () => navbarProvider.setIndex(3),
            ),
            _buildNavItem(
              context,
              icon: LucideIcons.chartNoAxesCombined,
              label: Provider.of<LanguageProvider>(
                context,
              ).translate('reports'),
              index: 4,
              isSelected: navbarProvider.selectedIndex == 4,
              onTap: () => navbarProvider.setIndex(4),
            ),
            _buildNavItem(
              context,
              icon: LucideIcons.settings,
              label: Provider.of<LanguageProvider>(
                context,
              ).translate('settings'),
              index: 5,
              isSelected: navbarProvider.selectedIndex == 5,
              onTap: () => navbarProvider.setIndex(5),
            ),
          ],
        ),
      ),
    );
    
    // Container(padding: EdgeInsets.all(4),
    //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    //   decoration: BoxDecoration(color: themeProvider.selectedTheme=='Light'?Colors.white: Colors.black.withOpacity(0.0), border: Border.all(color: themeProvider.themeTextColor.withOpacity(0.1)),
    //     borderRadius: BorderRadius.circular(100),
    //     // boxShadow: [
    //     //   BoxShadow(
    //     //     color: Colors.black.withOpacity(0.05),
    //     //     blurRadius: 20,
    //     //     offset: const Offset(0, 0),
    //     //   ),
    //     // ],
    //   ),
    //   child: ClipRRect(
    //     borderRadius: BorderRadius.circular(50),
    //     child: BottomNavigationBar(
    //       currentIndex: navbarProvider.selectedIndex,
    //       onTap: (index) => navbarProvider.setIndex(index),
    //       type: BottomNavigationBarType.fixed,
    //        backgroundColor:themeProvider.selectedTheme=='Light'?Colors.white: Colors.black.withOpacity(0.01),
    //       selectedItemColor: themeProvider.themeTextColor,
    //       unselectedItemColor: themeProvider.themeTextColor.withOpacity(0.5),
    //       selectedFontSize: 12,
    //       unselectedFontSize: 11,
    //       selectedLabelStyle: const TextStyle(
    //         fontWeight: FontWeight.w700,
    //         fontFamily: 'SF Pro',
    //       ),
    //       unselectedLabelStyle: const TextStyle(
    //         fontWeight: FontWeight.w400,
    //         fontFamily: 'SF Pro',
    //       ),
    //       items: [
    //         _bottomNavItem(context,LucideIcons.house, 'home'),
    //         _bottomNavItem(context,LucideIcons.users, 'customers'),
    //         _bottomNavItem(context,LucideIcons.store, 'vendors'),
    //         _bottomNavItem(context,LucideIcons.box, 'products'),
    //         _bottomNavItem(context,LucideIcons.chartNoAxesCombined, 'reports'),
    //         _bottomNavItem(context,LucideIcons.settings, 'settings'),
    //       ],
    //     ),
    //   ),
    // );
 
  },
),
           body: Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return Container(
                decoration: BoxDecoration(
                  gradient: themeProvider.themeGradientBGColor,
                  //  navBarProvider.isDarkMode==false
                  //     ? ThemeColors.blueRadialGradient
                  //     : const RadialGradient(
                  //         center: Alignment(0.0, -0.5),
                  //         radius: 1.5,
                  //         colors: [Colors.black,
                  //           Colors.black,
                  //           Colors.black,
                  //           Colors.black
                  //           // Color(0xFF1E3A8A),
                  //           // Color.fromARGB(255, 23, 50, 123),
                  //           // Color.fromARGB(255, 24, 44, 99),
                  //           // Color(0xFF0F172A),
                  //         ],
                  //         stops: [0.0, 0.5, 0.7, 1.0],
                  //       ),
                ),
                child:    SafeArea(
            child: Column(
              children: [
                // AppBar with liquid glass effect
                // LightGlassContainer(
                //   borderRadius: 16,
                    
                //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                //   padding: const EdgeInsets.all(12),
                GlassContainer(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  padding: const EdgeInsets.all(10),
                  surfaceOpacity: 0,
                  blurStrength: 0,
                  reflectionIntensity: 0.15,
                  borderRadius: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              _scaffoldKey.currentState?.openDrawer();
                            },
                            child: ProfileAvatar(),
                          ),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                authProvider.isLoading
                                    ? "Loading..."
                                    : "User",
                                style: TextStyle(
                                  fontFamily: 'SF Pro',
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: themeProvider.themeTextColor,
                                ),
                              ),
                              // Text(
                              //   authProvider.isLoading
                              //       ? ""
                              //       : "user@gmail.com",
                              //   style: TextStyle(
                              //     fontFamily: 'SF Pro',
                              //     fontSize: 14,
                              //     color: themeProvider.themeTextColor.withOpacity(0.7),
                              //   ),
                              // ),
                            ],
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(right:  6.0),
                        child: Image.asset(
                          "assets/appLogo.png",
                          // color: Colors.white,
                          scale: 5,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      
                    ],
                  ),
                ),
                // Screen content
                Expanded(child: _screens[navbarProvider.selectedIndex]),
                // Bottom navigation bar
            //   GlassContainer(
            //   borderRadius: 100,
                
            //   margin: const EdgeInsets.symmetric(
            //     horizontal: 16,
            //     vertical: 12,
            //   ),
            //   padding: const EdgeInsets.symmetric(
            //     vertical: 8,
            //     horizontal: 8,
            //   ),
            //   child: // Add this to your NavBar widget build method
            //   SizedBox(height: 50,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceAround,
            //       children: [
            //         _buildNavItem(
            //           context,
            //           icon: LucideIcons.house,
            //           label: Provider.of<LanguageProvider>(
            //             context,
            //           ).translate('home'),
            //           index: 0,
            //           isSelected: navbarProvider.selectedIndex == 0,
            //           onTap: () => navbarProvider.setIndex(0),
            //         ),
            //         _buildNavItem(
            //           context,
            //           icon: LucideIcons.users,
            //           label: Provider.of<LanguageProvider>(
            //             context,
            //           ).translate('customers'),
            //           index: 1,
            //           isSelected: navbarProvider.selectedIndex == 1,
            //           onTap: () => navbarProvider.setIndex(1),
            //         ),_buildNavItem(
            //           context,
            //           icon: LucideIcons.store,
            //           label: Provider.of<LanguageProvider>(
            //             context,
            //           ).translate('vendors'),
            //           index: 2,
            //           isSelected: navbarProvider.selectedIndex == 2,
            //           onTap: () => navbarProvider.setIndex(2),
            //         ),
            //         _buildNavItem(
            //           context,
            //           icon: LucideIcons.box,
            //           label: Provider.of<LanguageProvider>(
            //             context,
            //           ).translate('products'),
            //           index: 3,
            //           isSelected: navbarProvider.selectedIndex == 3,
            //           onTap: () => navbarProvider.setIndex(3),
            //         ),
            //         _buildNavItem(
            //           context,
            //           icon: LucideIcons.chartNoAxesCombined,
            //           label: Provider.of<LanguageProvider>(
            //             context,
            //           ).translate('reports'),
            //           index: 4,
            //           isSelected: navbarProvider.selectedIndex == 4,
            //           onTap: () => navbarProvider.setIndex(4),
            //         ),
            //         _buildNavItem(
            //           context,
            //           icon: LucideIcons.settings,
            //           label: Provider.of<LanguageProvider>(
            //             context,
            //           ).translate('settings'),
            //           index: 5,
            //           isSelected: navbarProvider.selectedIndex == 5,
            //           onTap: () => navbarProvider.setIndex(5),
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
             
              ],
            ),
          ),
                      
              );
            },
          ),
        );
      },
    );
  }
BottomNavigationBarItem _bottomNavItem(BuildContext context, IconData icon, String key) {
  final lang = Provider.of<LanguageProvider>(context, listen: false);
  return BottomNavigationBarItem(
    icon: Icon(icon, size: 24),
    activeIcon: Icon(icon, size: 28),
    label: lang.translate(key),
  );
}
  Widget _buildNavItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final Widget content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: isSelected ? 28 : 24,
          color: isSelected
              ? themeProvider.themeTextColor
              : themeProvider.themeTextColor.withOpacity(0.5),
        ),
        const SizedBox(width: 4),
       Text(
                label,
                style: TextStyle(
                  fontFamily: 'SF Pro',
                  fontSize: isSelected ? 12 : 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? themeProvider.themeTextColor
                      : themeProvider.themeTextColor.withOpacity(0.5),
                  letterSpacing: 0.2,
                ),
              )
            ,
      ],
    );

    return GestureDetector(
      onTap: onTap,
      child: 
      // isSelected
      //     ? GlassContainer(
      //         margin: EdgeInsets.zero,
      //         padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      //         borderRadius: 30,
      //         child: content,
      //       )
      //     :
           Padding(padding: const EdgeInsets.all(8), child: content),
    );
  }

  Widget _buildNavItem1(
    BuildContext context, {
    required IconData icon,
    required String label,
    required int index,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final Widget content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: isSelected ? 28 : 24,
          color: isSelected
              ? themeProvider.themeTextColor
              : themeProvider.themeTextColor.withOpacity(0.5),
        ),
        const SizedBox(width: 4),
        isSelected
            ? Text(
                label,
                style: TextStyle(
                  fontFamily: 'SF Pro',
                  fontSize: isSelected ? 12 : 11,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected
                      ? themeProvider.themeTextColor
                      : themeProvider.themeTextColor.withOpacity(0.5),
                  letterSpacing: 0.2,
                ),
              )
            : SizedBox(),
      ],
    );

    return GestureDetector(
      onTap: onTap,
      child: isSelected
          ? LiquidGlassEffect(
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              borderRadius: 30,
              child: content,
            )
          : Padding(padding: const EdgeInsets.all(8), child: content),
    );
  }
}

class LightGlassContainer extends StatelessWidget {
  final Widget? child;
  final double borderRadius;
  final double blurStrength;
  final double surfaceOpacity;
  final double reflectionIntensity;
  final EdgeInsets margin;
  final EdgeInsets padding;

  const LightGlassContainer({
    super.key,
    this.child,
    this.borderRadius = 32,
    this.blurStrength = 0,
    this.surfaceOpacity = 0.0,
    this.reflectionIntensity = 0.2,
    this.margin = const EdgeInsets.symmetric(horizontal: 0),
    this.padding = const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: themeProvider.themeTextColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class GlassContainer extends StatelessWidget {
  final Widget? child;
  final double borderRadius;
  final double blurStrength;
  final double surfaceOpacity;
  final double reflectionIntensity;
  final EdgeInsets margin;
  final EdgeInsets padding;

  const GlassContainer({
    super.key,
    this.child,
    this.borderRadius = 32,
    this.blurStrength = 0,
    this.surfaceOpacity = 0.0,
    this.reflectionIntensity = 0.3,
    this.margin = const EdgeInsets.symmetric(horizontal: 0),
    this.padding = const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, ChildBackButtonDispatcher) {
        return themeProvider.selectedTheme == "Light"
            ? Container(
                margin: margin,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(borderRadius),
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 0,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(padding: padding, child: child),
              )
            : LiquidGlassEffect(
                borderRadius: borderRadius,
                blurStrength: blurStrength,
                surfaceOpacity: surfaceOpacity,
                reflectionIntensity: reflectionIntensity,
                margin: margin,
                padding: padding,
baseColor: Colors.transparent,
                child: child ?? _defaultContent(context),
              );
      },
    );
  }

  Widget _defaultContent(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Now Playing',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.95),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.more_horiz, color: Colors.white.withOpacity(0.7)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
                ),
              ),
              child: const Center(
                child: Icon(Icons.music_note, color: Colors.white, size: 28),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'All Of Me',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.95),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Nao',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(0.08),
              ),
              child: const Icon(Icons.play_arrow, color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 14),
        // simple progress bar
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 6,
            color: Colors.white.withOpacity(0.08),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: 0.45,
              child: Container(color: Colors.white.withOpacity(0.9)),
            ),
          ),
        ),
      ],
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  final double size;
  final bool showBorder;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    this.size = 44,
    this.showBorder = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Consumer<ProfileImageProvider>(
      builder: (context, profileProvider, child) {
        if (profileProvider.isLoading) {
          return GlassContainer(
            margin: EdgeInsets.zero,
            padding: EdgeInsets.zero,
            borderRadius: 30,
            child: Icon(Icons.person, size: size / 2, color: Colors.black54),
          );
        }

        return GestureDetector(
          onTap: onTap,
          child: GlassContainer(
            margin: EdgeInsets.zero,
            padding: EdgeInsets.zero,
            borderRadius: 30,
            child: CircleAvatar(
              radius: size / 2,
              backgroundColor: profileProvider.hasImage
                  ? Colors.transparent
                  : Colors.white.withOpacity(0),
              backgroundImage: profileProvider.hasImage
                  ? MemoryImage(profileProvider.profileImageBytes!)
                  : null,
              child: !profileProvider.hasImage
                  ? Icon(
                      FontAwesomeIcons.user,
                      size: size / 2,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    )
                  : null,
            ),
          ),
        );
      },
    );
  }
}
