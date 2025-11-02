import 'dart:math';
import 'dart:math' as math;
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import 'dart:async';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui'; // Added for BackdropFilter

const kPrimaryColor = Color(0xFF764ba2);
const kSecondaryColor = Color(0xFF667eea);
const kPadding = 16.0;
const kBorderRadius = 20.0;

// Placeholder for GlassContainer (assuming it's defined elsewhere)
// class GlassContainer extends StatelessWidget {
//   final double borderRadius;
//   final EdgeInsets padding;
//   final Widget child;

//   const GlassContainer({
//     required this.borderRadius,
//     required this.padding,
//     required this.child,
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: padding,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(borderRadius),
//         color: Colors.white.withOpacity(0.1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }
// }

class HomeProvider extends ChangeNotifier {
  // Date range variables
  DateTime _startDate = DateTime.now().subtract(Duration(days: 30));
  DateTime _endDate = DateTime.now();
  bool _isDateFilterExpanded = false;
  bool _isLoading = false;
  String? _error;
  Map<String, dynamic>? _stats;

  // Field to store top 3 customers
  List<Map<String, dynamic>> _top3Customers = [];
  List<Map<String, dynamic>> get top3Customers => _top3Customers;

  // Getters
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;
  bool get isDateFilterExpanded => _isDateFilterExpanded;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Map<String, dynamic>? get stats => _stats;

  HomeProvider() {
    _initializeDates();
    fetchStats();
  }

  void _initializeDates() {
    DateTime now = DateTime.now();
    _endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    DateTime thirtyDaysAgo = now.subtract(Duration(days: 30));
    _startDate = DateTime(
      thirtyDaysAgo.year,
      thirtyDaysAgo.month,
      thirtyDaysAgo.day,
      0,
      0,
      0,
      0,
    );
  }

  void toggleDateFilterExpanded() {
    _isDateFilterExpanded = !_isDateFilterExpanded;
    notifyListeners();
  }

  void setDateRange(DateTime start, DateTime end) {
    _startDate = DateTime(start.year, start.month, start.day, 0, 0, 0, 0);
    _endDate = DateTime(end.year, end.month, end.day, 23, 59, 59, 999);
    notifyListeners();
    fetchStats();
  }

  void setQuickDateRange(int days) {
    DateTime now = DateTime.now();
    _endDate = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    DateTime startDay = now.subtract(Duration(days: days));
    _startDate = DateTime(
      startDay.year,
      startDay.month,
      startDay.day,
      0,
      0,
      0,
      0,
    );
    notifyListeners();
    fetchStats();
  }

  bool isQuickFilterSelected(int days) {
    DateTime now = DateTime.now();
    DateTime expectedStart = DateTime(
      now.subtract(Duration(days: days)).year,
      now.subtract(Duration(days: days)).month,
      now.subtract(Duration(days: days)).day,
      0,
      0,
      0,
      0,
    );
    DateTime expectedEnd = DateTime(
      now.year,
      now.month,
      now.day,
      23,
      59,
      59,
      999,
    );

    return _startDate.isAtSameMomentAs(expectedStart) &&
        _endDate.isAtSameMomentAs(expectedEnd);
  }

  Future<void> fetchStats() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Use hardcoded data
      _stats = _getHardcodedStats();
      _top3Customers = _stats!['top3Customers'] as List<Map<String, dynamic>>;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _handleError(e);
    }
  }

  Map<String, dynamic> _getHardcodedStats() {
    // Hardcoded top 3 customers
    List<Map<String, dynamic>> top3Customers = [
      {
        'name': 'John Doe',
        'totalAmount': 15000.0,
        'orderCount': 5,
        'lastOrderDate': DateTime.now().subtract(Duration(days: 2)),
        'phone': '+1234567890',
      },
      {
        'name': 'Jane Smith',
        'totalAmount': 12000.0,
        'orderCount': 3,
        'lastOrderDate': DateTime.now().subtract(Duration(days: 5)),
        'phone': '+0987654321',
      },
      {
        'name': 'Alice Johnson',
        'totalAmount': 8000.0,
        'orderCount': 2,
        'lastOrderDate': DateTime.now().subtract(Duration(days: 10)),
        'phone': '+1122334455',
      },
    ];

    // Hardcoded daily sales
    Map<String, double> dailySales = {
      'Mon': 2000.0,
      'Tue': 1500.0,
      'Wed': 3000.0,
      'Thu': 2500.0,
      'Fri': 4000.0,
      'Sat': 3500.0,
      'Sun': 1000.0,
    };

    // Hardcoded weekly sales
    Map<String, double> weeklySales = {
      'W42-2025': 8000.0,
      'W43-2025': 10000.0,
      'W44-2025': 7000.0,
    };

    // Hardcoded sales by customer
    Map<String, double> salesByCustomer = {
      'John Doe': 15000.0,
      'Jane Smith': 12000.0,
      'Alice Johnson': 8000.0,
    };

    // Hardcoded customer details
    Map<String, Map<String, dynamic>> customerDetails = {
      'John Doe': {
        'totalAmount': 15000.0,
        'orderCount': 5,
        'lastOrderDate': DateTime.now().subtract(Duration(days: 2)),
        'phone': '+1234567890',
      },
      'Jane Smith': {
        'totalAmount': 12000.0,
        'orderCount': 3,
        'lastOrderDate': DateTime.now().subtract(Duration(days: 5)),
        'phone': '+0987654321',
      },
      'Alice Johnson': {
        'totalAmount': 8000.0,
        'orderCount': 2,
        'lastOrderDate': DateTime.now().subtract(Duration(days: 10)),
        'phone': '+1122334455',
      },
    };

    return {
      'totalCustomers': 10,
      'totalProducts': 50,
      'totalEnquiries': 15,
      'totalStock': 200,
      'totalSales': 3500.0,
      'totalPurchases': 2500.0,
      'totalPurchaseReturn': 1800.0,
      'totalSalesReturn': 1200.0,
      'totalVendors': 8,
      'weeklySales': weeklySales,
      'dailySales': dailySales,
      'salesByCustomer': salesByCustomer,
      'customerDetails': customerDetails,
      'top3Customers': top3Customers,
      'dateRange': '${_formatDate(_startDate)} - ${_formatDate(_endDate)}',
    };
  }

  void _handleError(dynamic error) {
    _error = error.toString();
    _isLoading = false;
    _stats = _getDefaultStats();
    _top3Customers = [];
    notifyListeners();
  }

  Map<String, dynamic> _getDefaultStats() {
    return {
      'totalCustomers': 0,
      'totalProducts': 0,
      'totalEnquiries': 0,
      'totalStock': 0,
      'totalSales': 0.0,
      'weeklySales': <String, double>{},
      'dailySales': Map.fromIterable([
        'Mon',
        'Tue',
        'Wed',
        'Thu',
        'Fri',
        'Sat',
        'Sun',
      ], value: (_) => 0.0),
      'salesByCustomer': <String, double>{},
      'customerDetails': <String, Map<String, dynamic>>{},
      'top3Customers': <Map<String, dynamic>>[],
      'dateRange': '${_formatDate(_startDate)} - ${_formatDate(_endDate)}',
    };
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String formatDate(DateTime date) => _formatDate(date);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatelessWidget {
  const _HomeScreenContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Container(
          child: Consumer<HomeProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return _LoadingIndicator();
              }

              if (provider.error != null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 64, color: Colors.red),
                      SizedBox(height: 16),
                      Text(
                        'Error loading data',
                        style: TextStyle(fontSize: 18, color: Colors.red),
                      ),
                      SizedBox(height: 8),
                      Text(
                        provider.error!,
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => provider.fetchStats(),
                        child: Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (provider.stats == null) {
                return Center(
                  child: Text(
                    'No data available',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                );
              }

              final stats = provider.stats!;
              return RefreshIndicator(
                onRefresh: () => provider.fetchStats(),
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _HeaderSection(),
                    HorizontalCalendar(),
                    SizedBox(height: 8,),
                    DeliveryDashboardCard(date: DateTime.now(),),
                    // DeliveryCard(),
                    _SummarySection(stats: stats),

                    AnimatedTopThreeCustomersContainer(stats: stats),
                    _SalesOverviewSection(stats: stats),

                    ButtonsSection(),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(
            Color.fromARGB(255, 161, 106, 255),
          ),
        ),
        SizedBox(height: 16),
        Text(
          'Loading data...',
          style: TextStyle(
            color: Color.fromARGB(255, 146, 83, 255),
            fontSize: 16,
          ),
        ),
      ],
    ),
  );
}

class _HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: GlassContainer(
            borderRadius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      languageProvider.translate('business_summary'),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: themeProvider.themeTextColor,
                      ),
                    ),
                    // Language selector button
                    // IconButton(
                    //   icon: Icon(Icons.language, color: themeProvider.themeTextColor),
                    //   onPressed: () => showLanguageDialog(context),
                    // ),
                  ],
                ),
                SizedBox(height: 0),
                Row(
                  children: [
                    Text(
                      provider.stats?['dateRange'] ?? '',
                      style: TextStyle(
                        fontSize: 14,
                        color: themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => _showDateRangePicker(context, provider),
                        child: GlassContainer(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          margin: EdgeInsets.zero,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.calendar_month_rounded,
                                size: 22,
                                color: themeProvider.themeTextColor.withOpacity(0.8),
                              ),
                              SizedBox(width: 10),
                              Text(
                                languageProvider.translate('date_range'),
                                style: TextStyle(
                                  color: themeProvider.themeTextColor.withOpacity(0.8),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDateRangePicker(BuildContext context, HomeProvider provider) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(
        start: provider.startDate,
        end: provider.endDate,
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            // Liquid Glass color scheme
            colorScheme: ColorScheme.dark(
              primary: const Color(0xFF1E3A8A).withOpacity(0.8),
              onPrimary: Colors.white,
              surface: const Color(0xFF0F172A).withOpacity(0.95),
              onSurface: Colors.white.withOpacity(0.9),
              background: const Color(0xFF1E293B).withOpacity(0.9),
              onBackground: Colors.white.withOpacity(0.9),
              surfaceVariant: Colors.white.withOpacity(0.1),
              onSurfaceVariant: Colors.white.withOpacity(0.7),
            ),
            // Dialog theme for glass effect
            dialogTheme: DialogThemeData(
              backgroundColor: const Color(0xFF0F172A).withOpacity(0.95),
              elevation: 20,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
            ),
            // Text theme
            textTheme: TextTheme(
              headlineLarge: TextStyle(
                fontFamily: 'SF Pro',
                color: Colors.white.withOpacity(0.95),
                fontWeight: FontWeight.w600,
              ),
              headlineSmall: TextStyle(
                fontFamily: 'SF Pro',
                color: Colors.white.withOpacity(0.9),
                fontWeight: FontWeight.w500,
              ),
              bodyLarge: TextStyle(
                fontFamily: 'SF Pro',
                color: Colors.white.withOpacity(0.85),
              ),
              bodyMedium: TextStyle(
                fontFamily: 'SF Pro',
                color: Colors.white.withOpacity(0.75),
              ),
              labelLarge: TextStyle(
                fontFamily: 'SF Pro',
                color: Colors.white.withOpacity(0.9),
                fontWeight: FontWeight.w600,
              ),
            ),
            // Button theme
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.white.withOpacity(0.9),
                textStyle: const TextStyle(
                  fontFamily: 'SF Pro',
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            // Date picker theme
            datePickerTheme: DatePickerThemeData(
              backgroundColor: const Color(0xFF0F172A).withOpacity(0.95),
              headerBackgroundColor: const Color(0xFF1E3A8A).withOpacity(0.5),
              headerForegroundColor: Colors.white,
              dayForegroundColor: MaterialStateProperty.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.white;
                }
                return Colors.white.withOpacity(0.85);
              }),
              dayBackgroundColor: MaterialStateProperty.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return const Color(0xFF1E3A8A).withOpacity(0.8);
                }
                return Colors.transparent;
              }),
              todayForegroundColor: MaterialStateProperty.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.white;
                }
                return const Color(0xFF60A5FA);
              }),
              todayBackgroundColor: MaterialStateProperty.resolveWith((states) {
                if (states.contains(MaterialState.selected)) {
                  return const Color(0xFF1E3A8A).withOpacity(0.8);
                }
                return Colors.white.withOpacity(0.1);
              }),
              todayBorder: BorderSide(
                color: const Color(0xFF60A5FA).withOpacity(0.5),
                width: 1,
              ),
              dayOverlayColor: MaterialStateProperty.all(
                Colors.white.withOpacity(0.1),
              ),
              rangePickerBackgroundColor: const Color(
                0xFF0F172A,
              ).withOpacity(0.95),
              rangePickerHeaderBackgroundColor: const Color(
                0xFF1E3A8A,
              ).withOpacity(0.5),
              rangePickerHeaderForegroundColor: Colors.white,
              rangeSelectionBackgroundColor: const Color(
                0xFF1E3A8A,
              ).withOpacity(0.3),
              rangeSelectionOverlayColor: MaterialStateProperty.all(
                Colors.white.withOpacity(0.05),
              ),
              dividerColor: Colors.white.withOpacity(0.1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.05),
                  Colors.transparent,
                  Colors.black.withOpacity(0.1),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1E3A8A).withOpacity(0.3),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: child!,
          ),
        );
      },
    );

    if (picked != null) {
      provider.setDateRange(picked.start, picked.end);
    }
  }
}

class _SummarySection extends StatelessWidget {
  final Map<String, dynamic> stats;

  const _SummarySection({required this.stats});

  @override
  Widget build(BuildContext context) {
    final navBarProvider = Provider.of<NavbarScreenController>(context, listen: false);
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(2),
                  child: _SummaryCard(
                    label: languageProvider.translate('customers'),
                    value: stats['totalCustomers'].toString(),
                    color: Color.fromARGB(255, 79, 164, 255),
                    icon: LucideIcons.users,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(1),
                  child: _SummaryCard(
                    label: languageProvider.translate('products'),
                    value: stats['totalProducts'].toString(),
                    color: Color(0xFFFF6B00),
                    icon: LucideIcons.package,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(2),
                  child: _SummaryCard(
                    label: languageProvider.translate('vendors'),
                    value: stats['totalVendors'].toString(),
                    color: Color.fromARGB(255, 0, 255, 195),
                    icon: LucideIcons.store,
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(0),
                  child: _SummaryCard(
                    label: languageProvider.translate('enquiries'),
                    value: "${stats['totalEnquiries'].toStringAsFixed(0)}",
                    color: Color.fromARGB(255, 157, 121, 255),
                    icon: LucideIcons.notepadText,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(0),
                  child: _SummaryCardwithRiyalIcon(
                    label: languageProvider.translate('sales'),
                    value: "${stats['totalSales'].toStringAsFixed(0)}",
                    color: Color.fromARGB(255, 16, 246, 39),
                    icon: LucideIcons.shoppingCart,
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(2),
                  child: _SummaryCardWithImage(
                    label: languageProvider.translate('s_returns'),
                    value: "${stats['totalSalesReturn'].toStringAsFixed(0)}",
                    color: Color.fromARGB(255, 255, 179, 0),
                    imagePath: 'assets/return.png',
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(2),
                  child: _SummaryCardwithRiyalIcon(
                    label: languageProvider.translate('purchases'),
                    value: "${stats['totalPurchases'].toStringAsFixed(0)}",
                    color: Color(0xFF00E5FF),
                    icon: LucideIcons.shoppingBag,
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(1),
                  child: _SummaryCardWithImage(
                    label: languageProvider.translate('p_returns'),
                    value: "${stats['totalPurchaseReturn'].toStringAsFixed(0)}",
                    color: Color.fromARGB(255, 255, 5, 1),
                    imagePath: 'assets/return.png',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AnimatedTopThreeCustomersContainer extends StatefulWidget {
  final Map<String, dynamic> stats;

  const AnimatedTopThreeCustomersContainer({super.key, required this.stats});

  @override
  _AnimatedTopThreeCustomersContainerState createState() =>
      _AnimatedTopThreeCustomersContainerState();
}

class _AnimatedTopThreeCustomersContainerState
    extends State<AnimatedTopThreeCustomersContainer>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<Offset>> _slideAnimations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(3, (index) {
      return AnimationController(
        duration: const Duration(milliseconds: 500),
        vsync: this,
      );
    });

    _fadeAnimations = _controllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));
    }).toList();

    _slideAnimations = _controllers.map((controller) {
      return Tween<Offset>(
        begin: const Offset(-0.5, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOut));
    }).toList();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (int i = 0; i < _controllers.length; i++) {
        Future.delayed(Duration(milliseconds: i * 200), () {
          if (mounted && i < _controllers.length) {
            _controllers[i].forward();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _showCustomerDetailsDialog(
    BuildContext context,
    Map<String, dynamic> customer,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        final theme = Theme.of(context);
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 32,
            vertical: 24,
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.deepPurple.withOpacity(0.1),
                  child: Text(
                    (customer['name'] ?? 'U')[0].toUpperCase(),
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  customer['name'] ?? 'Customer Details',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple[700],
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Divider(),
                const SizedBox(height: 8),
                _DetailRow(
                  icon: Icons.attach_money,
                  label: "Total Amount",
                  value:
                      "₹${(customer['totalAmount'] as double).toStringAsFixed(2)}",
                  valueColor: Colors.green[700],
                ),
                const SizedBox(height: 10),
                _DetailRow(
                  icon: Icons.shopping_bag,
                  label: "Order Count",
                  value: "${customer['orderCount']}",
                  valueColor: Colors.blue[700],
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () => _makePhoneCall(customer['phone'] ?? ''),
                  child: _DetailRow(
                    icon: Icons.phone,
                    label: "Phone Number",
                    value: customer['phone'] ?? 'N/A',
                    valueColor: Colors.blue[700],
                  ),
                ),
                const SizedBox(height: 10),
                _DetailRow(
                  icon: Icons.calendar_today,
                  label: "Last Order Date",
                  value: customer['lastOrderDate'] != null
                      ? (customer['lastOrderDate'] as DateTime)
                            .toLocal()
                            .toString()
                            .split(' ')
                            .first
                      : 'N/A',
                  valueColor: Colors.deepPurple[700],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    icon: const Icon(Icons.close),
                    label: const Text("Close"),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    if (phoneNumber.isEmpty) return;
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);

    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        print('Could not launch $launchUri');
      }
    } catch (e) {
      print('Error making phone call: $e');
    }
  }

  
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final top3Customers = Provider.of<HomeProvider>(context).top3Customers;
    final rankColors = [
      Colors.amber[600],
      Colors.grey[400],
      Colors.orange[800],
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: GlassContainer(
        borderRadius: 20,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.translate('top_3_customers'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            if (top3Customers.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Center(
                  child: Text(
                    languageProvider.translate('no_customers_found'),
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ),
              )
            else
              ...top3Customers.asMap().entries.map((entry) {
                int index = entry.key;
                var customer = entry.value;

                return FadeTransition(
                  opacity: _fadeAnimations[index],
                  child: SlideTransition(
                    position: _slideAnimations[index],
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 0,
                        vertical: 6.0,
                      ),
                      child: GestureDetector(
                        onTap: () =>
                            _showCustomerDetailsDialog(context, customer),
                        child: GlassContainer(
                          borderRadius: 16,
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: rankColors[index]?.withOpacity(0.2),
                                  border: Border.all(
                                    color: rankColors[index] ?? Colors.grey,
                                    width: 2,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    customer['name'][0].toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: rankColors[index],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      customer['name'],
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: themeProvider.themeTextColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${customer['orderCount']} ${languageProvider.translate('orders')}",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "₹${customer['totalAmount'].toStringAsFixed(0)}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green[600],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: rankColors[index]?.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "#${index + 1}",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: rankColors[index],
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.deepPurple, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            color: valueColor ?? Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class _SalesOverviewSection extends StatelessWidget {
  final Map<String, dynamic> stats;

  const _SalesOverviewSection({required this.stats});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: GlassContainer(
        borderRadius: 20,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              languageProvider.translate('sales_overview'),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 12),
            SyncfusionBarChart(stats: stats),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 35),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 0),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: color.withOpacity(0.8),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryCardwithRiyalIcon extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _SummaryCardwithRiyalIcon({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 38),
            SizedBox(width: 8),
            Column(
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/Saudi_Riyal_Symbol.png',
                      width: 18,
                      height: 18,
                      color: color,
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w600,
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

class _SummaryCardWithImage extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  final String imagePath;

  const _SummaryCardWithImage({
    required this.label,
    required this.value,
    required this.color,

    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: 16,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset('$imagePath', width: 42, height: 45, color: color),
            //  SizedBox(width: 8),
            // Icon(icon, color: color, size: 38),
            SizedBox(width: 4),
            Column(
              children: [
                Row(
                  children: [
                    Image.asset(
                      'assets/Saudi_Riyal_Symbol.png',
                      width: 18,
                      height: 18,
                      color: color,
                    ),
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 0),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    color: color.withOpacity(0.8),
                    fontWeight: FontWeight.w600,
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


// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';

class HorizontalCalendar extends StatefulWidget {
  const HorizontalCalendar({Key? key}) : super(key: key);

  @override
  _HorizontalCalendarState createState() => _HorizontalCalendarState();
}

class _HorizontalCalendarState extends State<HorizontalCalendar> {
  late final ScrollController _scrollController;
  final int _initialLoadDays = 60;
  final int _loadMoreDays = 30;
  final double _itemWidth = 53.0; // 40 width + 12 padding
  
  List<DateTime> _dates = [];
  DateTime _earliestDate = DateTime.now();
  DateTime _latestDate = DateTime.now();
  bool _isLoadingBefore = false;
  bool _isLoadingAfter = false;

  @override
  void initState() {
    super.initState();
    _initializeDates();
    _scrollController = ScrollController();
    _scrollController.addListener(_scrollListener);
    
    // Scroll to today after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToToday(animate: false);
    });
  }

  void _initializeDates() {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    
    _earliestDate = todayStart.subtract(Duration(days: _initialLoadDays ~/ 2));
    _latestDate = todayStart.add(Duration(days: _initialLoadDays ~/ 2));
    
    _dates = List.generate(
      _initialLoadDays + 1,
      (i) => _earliestDate.add(Duration(days: i)),
    );
  }

  void _scrollListener() {
    if (_scrollController.position.pixels <= 100 && !_isLoadingBefore) {
      _loadMoreDatesBefore();
    }
    
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 100 && !_isLoadingAfter) {
      _loadMoreDatesAfter();
    }
  }

  void _loadMoreDatesBefore() {
    if (_isLoadingBefore) return;
    
    setState(() {
      _isLoadingBefore = true;
      final newEarliestDate = _earliestDate.subtract(Duration(days: _loadMoreDays));
      final newDates = List.generate(
        _loadMoreDays,
        (i) => newEarliestDate.add(Duration(days: i)),
      );
      
      _dates = [...newDates, ..._dates];
      _earliestDate = newEarliestDate;
      _isLoadingBefore = false;
    });
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(
          _scrollController.offset + (_loadMoreDays * _itemWidth),
        );
      }
    });
  }

  void _loadMoreDatesAfter() {
    if (_isLoadingAfter) return;
    
    setState(() {
      _isLoadingAfter = true;
      final newDates = List.generate(
        _loadMoreDays,
        (i) => _latestDate.add(Duration(days: i + 1)),
      );
      
      _dates = [..._dates, ...newDates];
      _latestDate = _latestDate.add(Duration(days: _loadMoreDays));
      _isLoadingAfter = false;
    });
  }

  void _scrollToToday({bool animate = true}) {
    if (!_scrollController.hasClients) return;
    
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    
    final todayIndex = _dates.indexWhere((date) => _isSameDay(date, todayStart));
    
    if (todayIndex != -1) {
      // Calculate offset to center today's date
      final screenWidth = MediaQuery.of(context).size.width;
      final centerOffset = (todayIndex * _itemWidth) - (screenWidth / 2) + (_itemWidth / 2);
      
      if (animate) {
        _scrollController.animateTo(
          centerOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      } else {
        _scrollController.jumpTo(
          centerOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
        );
      }
    }
  }

  void _scrollToDateRange(DateTime start, DateTime end, {bool animate = true}) {
    if (!_scrollController.hasClients) return;
    
    // Find start date index
    final startIndex = _dates.indexWhere((date) => _isSameDay(date, start));
    
    if (startIndex != -1) {
      // Calculate offset to show the start of the range centered or visible
      final screenWidth = MediaQuery.of(context).size.width;
      final centerOffset = (startIndex * _itemWidth) - (screenWidth / 2) + (_itemWidth / 2);
      
      if (animate) {
        _scrollController.animateTo(
          centerOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      } else {
        _scrollController.jumpTo(
          centerOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
        );
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isInRange(DateTime candidate, DateTime start, DateTime end) {
    final c = DateTime(candidate.year, candidate.month, candidate.day);
    final s = DateTime(start.year, start.month, start.day);
    final e = DateTime(end.year, end.month, end.day);
    return (c.isAtSameMomentAs(s) || c.isAfter(s)) &&
        (c.isAtSameMomentAs(e) || c.isBefore(e));
  }

  // Helper method to get weekday label with language support
  String _getWeekdayLabel(int weekday, LanguageProvider languageProvider) {
    const shortDays = ['sun', 'mon', 'tue', 'wed', 'thu', 'fri', 'sat'];
    return languageProvider.translate(shortDays[weekday % 7]);
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);
    final provider = Provider.of<HomeProvider>(context);
    final start = provider.startDate;
    final end = provider.endDate;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Quick filter chips
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              _QuickChip(
                label: languageProvider.translate('7d'),
                selected: provider.isQuickFilterSelected(7),
                onTap: () {
                  provider.setQuickDateRange(7);
                  // Scroll to show the date range after a brief delay
                  Future.delayed(const Duration(milliseconds: 100), () {
                    _scrollToDateRange(provider.startDate, provider.endDate);
                  });
                },
              ),
              const SizedBox(width: 8),
              _QuickChip(
                label: languageProvider.translate('30d'),
                selected: provider.isQuickFilterSelected(30),
                onTap: () {
                  provider.setQuickDateRange(30);
                  // Scroll to show the date range after a brief delay
                  Future.delayed(const Duration(milliseconds: 100), () {
                    _scrollToDateRange(provider.startDate, provider.endDate);
                  });
                },
              ),
              const SizedBox(width: 8),
              _QuickChip(
                label: languageProvider.translate('today'),
                selected: _isSameDay(start, DateTime.now()) &&
                    _isSameDay(end, DateTime.now()),
                onTap: () {
                  provider.setDateRange(DateTime.now(), DateTime.now());
                  _scrollToToday(animate: true);
                },
              ),
              const Spacer(),
              IconButton(
                onPressed: () => _scrollToToday(animate: true),
                icon: Icon(
                  Icons.today,
                  color: themeProvider.themeTextColor,
                ),
              ),
            ],
          ),
        ),
    
        const SizedBox(height: 8),
    
        // Horizontal date list with infinite scroll
        GlassContainer(
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 16),
          borderRadius: 15,
          child: SizedBox(
            height: 90,
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _dates.length,
              itemBuilder: (context, index) {
                final date = _dates[index];
                final isSelectedSingle =
                    _isSameDay(start, end) && _isSameDay(start, date);
                final inRange = _isInRange(date, start, end);
                final isStart = _isSameDay(date, start);
                final isEnd = _isSameDay(date, end);
                final isToday = _isSameDay(date, DateTime.now());
              
                // Get weekday label with language support
                final weekdayLabel = _getWeekdayLabel(date.weekday, languageProvider);
                
                // Format day number (convert to Arabic numerals if needed)
                final dayLabel = languageProvider.isArabic 
                  ? _convertToArabicNumerals(date.day.toString())
                  : date.day.toString();
              
                Color bgColor;
                Color textColor;
                if (isSelectedSingle) {
                  bgColor = const Color(0xFF63BDFE);
                  textColor = themeProvider.themeTextColor;
                } else if (isStart || isEnd) {
                  bgColor = const Color(0xFF6DC2FF);
                  textColor = themeProvider.themeTextColor;
                } else if (inRange) {
                  bgColor = const Color(0x988BC7F1);
                  textColor = themeProvider.themeTextColor;
                } else {
                  bgColor = Colors.transparent;
                  textColor = themeProvider.themeTextColor.withOpacity(0.85);
                }
              
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6.0),
                  child: GestureDetector(
                    onTap: () {
                      provider.setDateRange(date, date);
                    },
                    onLongPress: () async {
                      final picked = await showDateRangePicker(
                        context: context,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                        initialDateRange: DateTimeRange(start: date, end: date),
                      );
                      if (picked != null) {
                        provider.setDateRange(picked.start, picked.end);
                        // Scroll to show the selected range
                        _scrollToDateRange(picked.start, picked.end);
                      }
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          weekdayLabel,
                          style: TextStyle(
                            color: textColor.withOpacity(0.8),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: bgColor.withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: GlassContainer(
                            padding: EdgeInsets.zero,
                            child: Container(
                              width: 40,
                              height: 45,
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  dayLabel,
                                  style: TextStyle(
                                    color: textColor,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        if (isToday && !isStart && !isEnd)
                          Text(
                            languageProvider.translate('today'),
                            style: TextStyle(
                              color: themeProvider.themeTextColor.withOpacity(0.6),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        else if (isStart && !isEnd)
                          Text(
                            languageProvider.translate('start'),
                            style: TextStyle(
                              color: themeProvider.themeTextColor.withOpacity(0.6),
                              fontSize: 10,
                            ),
                          )
                        else if (isEnd && !isStart)
                          Text(
                            languageProvider.translate('end'),
                            style: TextStyle(
                              color: themeProvider.themeTextColor.withOpacity(0.6),
                              fontSize: 10,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  // Helper method to convert English numerals to Arabic numerals
  String _convertToArabicNumerals(String number) {
    const Map<String, String> arabicNumerals = {
      '0': '٠',
      '1': '١',
      '2': '٢',
      '3': '٣',
      '4': '٤',
      '5': '٥',
      '6': '٦',
      '7': '٧',
      '8': '٨',
      '9': '٩',
    };
    
    String result = number;
    arabicNumerals.forEach((key, value) {
      result = result.replaceAll(key, value);
    });
    return result;
  }
}


class _QuickChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool selected;
  const _QuickChip({
    Key? key,
    required this.label,
    required this.onTap,
    this.selected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);  
    final color = selected ? themeProvider.themeTextColor .withOpacity(0.3):Colors.transparent;
    final textColor = selected ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.85);
    return GestureDetector(
      onTap: onTap,child: GlassContainer(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Container(
        
          // padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
           
            boxShadow: [
      BoxShadow(
        color: color.withOpacity(selected?0.5:0), // Shadow color
        blurRadius: 14, // Softness of the shadow
        offset: Offset(0, 0), // Horizontal and vertical offset
      ),
    ],
            // borderRadius: BorderRadius.circular(12),
            // border: Border.all(color: Colors.white.withOpacity(0.04)),
          ),
          child: Text(
            label,
            style: TextStyle(color: textColor, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}


class DeliveryDashboardCard extends StatefulWidget {
  final int totalDeliveries;
  final int completedDeliveries;
  final int pendingDeliveries;
  final int totalBottles;
  final int completedBottles;
  final int pendingBottles;
  final DateTime date;

  const DeliveryDashboardCard({
    Key? key,
    this.totalDeliveries = 20,
    this.completedDeliveries = 15,
    this.pendingDeliveries = 5,
    this.totalBottles = 200,
    this.completedBottles = 120,
    this.pendingBottles = 80,
    required this.date,
  }) : super(key: key);

  @override
  State<DeliveryDashboardCard> createState() => _DeliveryDashboardCardState();
}

class _DeliveryDashboardCardState extends State<DeliveryDashboardCard>
    with TickerProviderStateMixin {
  late AnimationController _progressController;
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  
  late Animation<double> _progressAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    
    // Progress animation for gauge
    _progressController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );
    
    _progressAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeOutCubic,
    ));

    // Fade animation for text
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    ));

    // Scale animation for stats
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    // Start animations
    _progressController.forward();
    _fadeController.forward();
    Future.delayed(Duration(milliseconds: 300), () {
      _scaleController.forward();
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
     final languageProvider = Provider.of<LanguageProvider>(context);
    final completionPercentage = (widget.completedDeliveries / widget.totalDeliveries * 100).round();
    final dayName = _getDayName(widget.date.weekday, languageProvider);
    final formattedDate = '${widget.date.day.toString().padLeft(2, '0')}/${widget.date.month.toString().padLeft(2, '0')}/${widget.date.year}';

    return AnimatedBuilder(
      animation: Listenable.merge([_progressAnimation, _fadeAnimation, _scaleAnimation]),
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
           child: GlassContainer(borderRadius: 15,  padding: EdgeInsets.all(0) ,margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8   ),
          //   margin: EdgeInsets.all(16),
          //   decoration: BoxDecoration(
          //     gradient: LinearGradient(
          //       begin: Alignment.topLeft,
          //       end: Alignment.bottomRight,
          //       colors: [
          //         Color(0xFF3B5998),
          //         Color(0xFF2E4A7C),
          //         Color(0xFF1E3A5F),
          //       ],
          //     ),
          //     borderRadius: BorderRadius.circular(24),
          //     boxShadow: [
          //       BoxShadow(
          //         color: Colors.black.withOpacity(0.3),
          //         blurRadius: 20,
          //         offset: Offset(0, 10),
          //       ),
          //     ],
          //   ),
            child: Stack(
              children: [
                // Animated background patterns
                Positioned(
                  top: 40,
                  left: 40,
                  child: TweenAnimationBuilder(
                    duration: Duration(seconds: 3),
                    tween: Tween<double>(begin: 0, end: 1),
                    builder: (context, double value, child) {
                      return Transform.scale(
                        scale: 0.8 + (value * 0.2),
                        child: Opacity(
                          opacity: 0.05 * value,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: themeProvider.themeTextColor ,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Positioned(
                  bottom: 40,
                  right: 40,
                  child: TweenAnimationBuilder(
                    duration: Duration(seconds: 3),
                    tween: Tween<double>(begin: 0, end: 1),
                    builder: (context, double value, child) {
                      return Transform.scale(
                        scale: 0.8 + (value * 0.2),
                        child: Opacity(
                          opacity: 0.05 * value,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.lightBlue,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                // Content
                Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: languageProvider.isArabic 
                              ? CrossAxisAlignment.end 
                              : CrossAxisAlignment.start,
                            children: [
                              Text(
                                languageProvider.translate('today'),
                                style: TextStyle(
                                  color: themeProvider.themeTextColor.withOpacity(0.9),
                                  fontSize: 18,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                languageProvider.translate('todays_deliveries').split(' ').last,
                                style: TextStyle(
                                  color: themeProvider.themeTextColor,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: languageProvider.isArabic 
                              ? CrossAxisAlignment.start 
                              : CrossAxisAlignment.end,
                            children: [
                              Text(
                                formattedDate,
                                style: TextStyle(
                                  color: themeProvider.themeTextColor.withOpacity(0.9),
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                dayName,
                                style: TextStyle(
                                  color: themeProvider.themeTextColor.withOpacity(0.9),
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      
                      SizedBox(height: 32),
                      
                      // Animated Progress Circle
                      Center(
                        child: SizedBox(
                          height: 140,
                          child: CustomPaint(
                            painter: SemiCircleProgressPainter(
                              percentage: completionPercentage,
                              progress: _progressAnimation.value,
                            ),
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.only(top: 30),
                                child: TweenAnimationBuilder(
                                  duration: Duration(milliseconds: 2000),
                                  tween: IntTween(begin: 0, end: completionPercentage),
                                  curve: Curves.easeOutCubic,
                                  builder: (context, int value, child) {
                                    return Text(
                                      '$value%',
                                      style: TextStyle(
                                        color: themeProvider.themeTextColor ,
                                        fontSize: 48,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      
                      // SizedBox(height: 32),
                      
                      // // Animated Stats Grid
                      // ScaleTransition(
                      //   scale: _scaleAnimation,
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
                      //     children: [
                      //       _buildStatColumn('Total', widget.totalDeliveries, 0),
                      //       _buildStatColumn('Completed', widget.completedDeliveries, 200),
                      //       _buildStatColumn('Pending', widget.pendingDeliveries, 400),
                      //     ],
                      //   ),
                      // ),
                      
                      // SizedBox(height: 24),
                      
                      // Animated Bottom Stats
                      FadeTransition(
                        opacity: _fadeAnimation,
                        child: Container(
                          padding: EdgeInsets.only(top: 24),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(
                                color: themeProvider.themeTextColor.withOpacity(0.2),
                                width: 1,
                              ),
                            ),
                          ),
                          child: Column(
                            children: [
                              Row(crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(bottom:8.0),
                                    child: Icon(LucideIcons.users600, color: themeProvider.themeTextColor, size: 24),
                                  ),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: _buildStatColumn(
                                      languageProvider.translate('total'), 
                                      widget.totalDeliveries, 
                                      0,
                                      languageProvider,
                                    ),
                                  ),
                                  Expanded(
                                    child: _buildStatColumn(
                                      languageProvider.translate('completed'), 
                                      widget.completedDeliveries, 
                                      200,
                                      languageProvider,
                                    ),
                                  ),
                                  Expanded(
                                    child: _buildStatColumn(
                                      languageProvider.translate('pending'), 
                                      widget.pendingDeliveries, 
                                      400,
                                      languageProvider,
                                    ),
                                  ),
                                ],
                              ),
                              
                              SizedBox(height: 12),
                              
                              // Bottles Row
                              Row(
                                children: [
                                  Icon(LucideIcons.boxes400, color: themeProvider.themeTextColor, size: 24),
                                  SizedBox(width: 16),
                                  Expanded(
                                    child: _buildAnimatedNumber(widget.totalBottles),
                                  ),
                                  Expanded(
                                    child: _buildAnimatedNumber(widget.completedBottles),
                                  ),
                                  Expanded(
                                    child: _buildAnimatedNumber(widget.pendingBottles),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

 Widget _buildStatColumn(String label, int value, int delay, LanguageProvider languageProvider) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 1500),
      tween: IntTween(begin: 0, end: value),
      curve: Curves.easeOutCubic,
      builder: (context, int animatedValue, child) {
        return Column(
          children: [
            Text(
              label,
              style: TextStyle(
                color: themeProvider.themeTextColor.withOpacity(0.8),
                fontSize: 14,
              ),
            ),
            SizedBox(height: 8),
            Text(
              _formatNumber(animatedValue),
              style: TextStyle(
                color: themeProvider.themeTextColor,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildAnimatedNumber(int targetNumber) {
    final themeProvider=Provider.of<ThemeProvider>(context);  
    return TweenAnimationBuilder(
      duration: Duration(milliseconds: 1800),
      tween: IntTween(begin: 0, end: targetNumber),
      curve: Curves.easeOutCubic,
      builder: (context, int value, child) {
        return Text(
          _formatNumber(value),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: themeProvider.themeTextColor,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        );
      },
    );
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  String _getDayName(int weekday, LanguageProvider languageProvider) {
    const daysEn = ['monday', 'tuesday', 'wednesday', 'thursday', 'friday', 'saturday', 'sunday'];
    return languageProvider.translate(daysEn[weekday - 1]);
  }
}

class SemiCircleProgressPainter extends CustomPainter {
  final themeProvider=ThemeProvider();  
  final int percentage;
  final double progress;

  SemiCircleProgressPainter({
    required this.percentage,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height - 20);
    final radius = size.width / 2 - 20;

    // Background arc
    final backgroundPaint = Paint()
      ..color = themeProvider.themeTextColor.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      backgroundPaint,
    );

    // Animated progress arc
    final progressPaint = Paint()
      ..color = Color(0xFF60D5FA)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi * (percentage / 100) * progress,
      false,
      progressPaint,
    );

    // Animated needle
    final needleAngle = math.pi + (math.pi * percentage / 100 * progress);
    final needleEnd = Offset(
      center.dx + radius * math.cos(needleAngle),
      center.dy + radius * math.sin(needleAngle),
    );

    final needlePaint = Paint()
      ..color = themeProvider.themeTextColor
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(center, needleEnd, needlePaint);

    // Needle center dot
    canvas.drawCircle(
      center,
      4,
      Paint()..color = themeProvider.themeTextColor,
    );
  }

  @override
  bool shouldRepaint(covariant SemiCircleProgressPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

// Usage Example:
// DeliveryDashboardCard(
//   date: DateTime.now(),
// )
// Usage Example:
// DeliveryDashboardCard(
//   date: DateTime.now(),
// )
class DeliveryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 200,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF2A4066), // Blue background
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Background with subtle pattern (simulated with a container)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF2A4066),
                    Color(0xFF1E2A44),
                  ],
                ),
              ),
            ),
          ),
          // Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Deliveries",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    "25/10/2025\nSaturday",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Center(
                child: CustomPaint(
                  size: Size(200, 100),
                  painter: ProgressArcPainter(percentage: 0.18),
                  child: Center(
                    child: Text(
                      "18%",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.people, color: Colors.white70, size: 20),
                      Text("Total", style: TextStyle(color: Colors.white70)),
                      Text("14,300", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("18,000", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.check_circle, color: Colors.white70, size: 20),
                      Text("Completed", style: TextStyle(color: Colors.white70)),
                      Text("14,000", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("16,000", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.hourglass_empty, color: Colors.white70, size: 20),
                      Text("Pending", style: TextStyle(color: Colors.white70)),
                      Text("300", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Text("2,000", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProgressArcPainter extends CustomPainter {
  final double percentage;

  ProgressArcPainter({required this.percentage});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    const radius = 50.0;
    const startAngle = -0.5 * 3.14; // Start from top
    final sweepAngle = 2 * 3.14 * percentage; // Proportion of the circle

    // Background arc (full circle)
    final backgroundPaint = Paint()
      ..color = Colors.white24
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      2 * 3.14, // Full circle
      false,
      backgroundPaint,
    );

    // Progress arc
    final progressPaint = Paint()
      ..color = Color(0xFF4A90E2) // Blue from the image
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
class ChartData {
  final String category;
  final double amount;
  final Color color;

  ChartData(this.category, this.amount, this.color);
}

class SyncfusionBarChart extends StatefulWidget {
  final Map<String, dynamic> stats;

  const SyncfusionBarChart({super.key, required this.stats});

  @override
  State<SyncfusionBarChart> createState() => _SyncfusionBarChartState();
}

class _SyncfusionBarChartState extends State<SyncfusionBarChart> {
  late TooltipBehavior _tooltip;
  late List<ChartData> chartData;

  @override
  void initState() {
    super.initState();
    _tooltip = TooltipBehavior(
      enable: true,
      color: Colors.black87,
      textStyle: TextStyle(color: Colors.white, fontSize: 12),
    );

    // Extract data from stats
    chartData = [
      ChartData(
        'Sales',
        (widget.stats['totalSales'] as double? ?? 35000.0) /
            1000, // Convert to thousands
        Color.fromARGB(162, 29, 159, 0),
      ),
      ChartData(
        'Purchases',
        (widget.stats['totalPurchases'] as double? ?? 25000.0) / 1000,
        Color.fromARGB(151, 0, 229, 255),
      ),
      ChartData(
        'P.Returns',
        (widget.stats['totalPurchaseReturn'] as double? ?? 180.0) /
            1000, // Scale differently for visibility
        Color.fromARGB(169, 229, 56, 53),
      ),
      ChartData(
        'S.Returns',
        (widget.stats['totalSalesReturn'] as double? ?? 120.0) /
            1000, // Scale differently for visibility
        Color.fromARGB(191, 255, 136, 0),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return Container(
      height: 200,
      // padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: themeProvider.themeTextColor.withOpacity(0.0),
      ),
      child: SfCartesianChart(
        backgroundColor: Colors.transparent,
        borderColor: Colors.transparent,
        plotAreaBorderWidth: 0,
        tooltipBehavior: _tooltip,
        primaryXAxis: CategoryAxis(
          majorGridLines: MajorGridLines(width: 0),
          labelStyle: TextStyle(
            color: themeProvider.themeTextColor.withOpacity(0.7),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
          axisLine: AxisLine(width: 0),
        ),
        primaryYAxis: NumericAxis(
          majorGridLines: MajorGridLines(
            width: 1,
            color: themeProvider.themeTextColor.withOpacity(0.1),
          ),
          labelStyle: TextStyle(
            color: themeProvider.themeTextColor.withOpacity(0.7),
            fontSize: 10,
          ),
          axisLine: AxisLine(width: 0),
          title: AxisTitle(
            text: 'Amount (in thousands)',
            textStyle: TextStyle(
              color: themeProvider.themeTextColor.withOpacity(0.5),
              fontSize: 12,
            ),
          ),
        ),
        series: <CartesianSeries<ChartData, String>>[
          ColumnSeries<ChartData, String>(
            dataSource: chartData,
            xValueMapper: (ChartData data, _) => data.category,
            yValueMapper: (ChartData data, _) => data.amount,
            pointColorMapper: (ChartData data, _) => data.color,
            borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            dataLabelSettings: DataLabelSettings(
              isVisible: true,
              labelAlignment: ChartDataLabelAlignment.top,
              textStyle: TextStyle(
                color: themeProvider.themeTextColor,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
              builder: (data, point, series, pointIndex, seriesIndex) {
                final chartData = data as ChartData;
                // Show actual values based on category
                String displayValue;
                if (chartData.category.contains('Returns')) {
                  displayValue =
                      '${(chartData.amount * 1000).toStringAsFixed(0)}';
                } else {
                  displayValue =
                      '${(chartData.amount * 1000).toStringAsFixed(0)}';
                }
                return Container(
                  padding: EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                  decoration: BoxDecoration(
                    color: chartData.color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    displayValue,
                    style: TextStyle(
                      color: themeProvider.themeTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
            spacing: 0.1,
          ),
        ],
      ),
    );
  }
}

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<LanguageProvider>(context);
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.userPlus,
                  onPressed: () {},
                  label: languageProvider.translate('add_customer'),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: Icons.add_business_outlined,
                  onPressed: () {},
                  label: languageProvider.translate('add_vendor'),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: NavigationButton(
                  icon: Icons.add_shopping_cart,
                  onPressed: () {},
                  label: languageProvider.translate('add_sale'),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.shoppingBag,
                  onPressed: () {},
                  label: languageProvider.translate('add_purchase'),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: NavigationButton(
                  icon: Icons.assignment_returned_outlined,
                  onPressed: () {},
                  label: languageProvider.translate('add_s_return'),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.clipboardPaste,
                  onPressed: () {},
                  label: languageProvider.translate('add_p_return'),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.packagePlus,
                  onPressed: () {},
                  label: languageProvider.translate('add_product'),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.fileText,
                  onPressed: () {},
                  label: languageProvider.translate('reports'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class NavigationButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String label;
  const NavigationButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return GlassContainer(
      borderRadius: 16,
      
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      margin: EdgeInsets.all(0),
      child: GestureDetector(
        onTap: () {
          onPressed();
        },
        child: SizedBox(
          height: 45,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(icon, color: themeProvider.themeTextColor),
                  SizedBox(width: 5),
                  Text(label, style: TextStyle(fontSize: 16, color: themeProvider.themeTextColor)),
                ],
              ),
              Icon(Icons.keyboard_arrow_right, color: themeProvider.themeTextColor.withOpacity(.5)),  
            ],
          ),
        ),
      ),
    );
  }
}
