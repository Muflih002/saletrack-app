import 'dart:math';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:saletrack/controllers/navBarScreenController/navBarScreenController.dart';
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
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: GlassContainer(
            borderRadius: 20,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Business Overview",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      provider.stats?['dateRange'] ?? '',
                      style: TextStyle(fontSize: 14, color: Colors.white60),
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
                                color: Colors.white,
                              ),
                              SizedBox(width: 10),
                              Text(
                                'Date Range',
                                style: TextStyle(
                                  color: Colors.white,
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
    final navBarProvider = Provider.of<NavbarScreenController>(
      context,
      listen: false,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: [
          // Row 1: Customers & Products
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(2), // Customer screen
                  child: _SummaryCard(
                    label: "Customers",
                    value: stats['totalCustomers'].toString(),
                    color: Color(0xFF007BFF),
                    icon: LucideIcons.users, // Better customer icon
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(1), // Products screen
                  child: _SummaryCard(
                    label: "Products",
                    value: stats['totalProducts'].toString(),
                    color: Color(0xFFFF6B00),
                    icon: LucideIcons.package, // Product inventory icon
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 15),

          // Row 2: Vendors & Enquiries
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(2), // Vendors screen
                  child: _SummaryCard(
                    label: "Vendors",
                    value: stats['totalVendors'].toString(),
                    color: Color(0xFF00C853),
                    icon: LucideIcons.store, // Vendor/Business icon
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(0), // Enquiries screen
                  child: _SummaryCard(
                    label: "Enquiries",
                    value: "${stats['totalEnquiries'].toStringAsFixed(0)}",
                    color: Color(0xFF7C4DFF),
                    icon: LucideIcons.messageSquare, // Enquiry/Question icon
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 15),

          // Row 3: Sales Returns & Purchase Returns
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: InkWell(
                  onTap: () => navBarProvider.setIndex(0), // Sales screen
                  child: _SummaryCardwithRiyalIcon(
                    label: "Sales",
                    value: "${stats['totalSales'].toStringAsFixed(0)}",
                    color: Color(0xFFFF4081),
                    icon: LucideIcons.shoppingCart, // Point of sale icon
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () =>
                      navBarProvider.setIndex(2), // Sales Returns screen
                  child: _SummaryCardWithImage(
                    label: "Sales Returns",
                    value: "${stats['totalSalesReturn'].toStringAsFixed(0)}",
                    color: Color(0xFFFFD600),
                    imagePath: 'assets/return.png', // Return icon
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 15),

          // Row 4: Purchase Orders & Sales
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: () =>
                      navBarProvider.setIndex(2), // Purchase Orders screen
                  child: _SummaryCardwithRiyalIcon(
                    label: "Purchases",
                    value: "${stats['totalPurchases'].toStringAsFixed(0)}",
                    color: Color(0xFF00E5FF),
                    icon: LucideIcons.shoppingBag, // Shopping cart for purchase
                  ),
                ),
              ),
              SizedBox(width: 15),
              Expanded(
                child: InkWell(
                  onTap: () =>
                      navBarProvider.setIndex(1), // Purchase Returns screen
                  child: _SummaryCardWithImage(
                    label: "Purchase Returns",
                    value: "${stats['totalPurchaseReturn'].toStringAsFixed(0)}",
                    color: Color(0xFFE53935),
                    imagePath: 'assets/return.png', // Undo/Return icon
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
            const Text(
              "Top 3 Customers",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 16),
            if (top3Customers.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0),
                child: Center(
                  child: Text(
                    "No customers found for selected date range",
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
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${customer['orderCount']} orders",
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
                                      color: rankColors[index]?.withOpacity(
                                        0.1,
                                      ),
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: GlassContainer(
        borderRadius: 20,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Sales Overview",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 12),
            SyncfusionBarChart(stats: stats),
            // Example data point
            // Uncomment if you have a _DailySalesBarChart widget
            // SizedBox(
            //   height: 150,
            //   child: _DailySalesBarChart(dailySales: stats['dailySales']),
            // ),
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
                SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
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
                SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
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
            Image.asset('$imagePath', width: 50, height: 45, color: color),
            //  SizedBox(width: 8),
            // Icon(icon, color: color, size: 38),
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
                SizedBox(height: 2),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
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
    return Container(
      height: 200,
      // padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white.withOpacity(0.0),
      ),
      child: SfCartesianChart(
        backgroundColor: Colors.transparent,
        borderColor: Colors.transparent,
        plotAreaBorderWidth: 0,
        tooltipBehavior: _tooltip,
        primaryXAxis: CategoryAxis(
          majorGridLines: MajorGridLines(width: 0),
          labelStyle: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
          axisLine: AxisLine(width: 0),
        ),
        primaryYAxis: NumericAxis(
          majorGridLines: MajorGridLines(
            width: 1,
            color: Colors.white.withOpacity(0.1),
          ),
          labelStyle: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 10,
          ),
          axisLine: AxisLine(width: 0),
          title: AxisTitle(
            text: 'Amount (in thousands)',
            textStyle: TextStyle(
              color: Colors.white.withOpacity(0.5),
              fontSize: 11,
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
                color: Colors.white,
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
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  decoration: BoxDecoration(
                    color: chartData.color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    displayValue,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
            spacing: 0.2,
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
                  label: 'Add Customer',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: Icons.add_business_outlined,
                  onPressed: () {},
                  label: 'Add Vendor',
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
                  label: 'Add Sale',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.shoppingBag,
                  onPressed: () {},
                  label: 'Add Purchase',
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
                  label: 'Add S.Return',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.clipboardPaste,
                  onPressed: () {},
                  label: 'Add P.Return',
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
                  label: 'Add Product',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: NavigationButton(
                  icon: LucideIcons.fileText,
                  onPressed: () {},
                  label: 'Reports',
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
                  Icon(icon, color: Colors.white),
                  SizedBox(width: 5),
                  Text(label, style: TextStyle(fontSize: 16, color: Colors.white)),
                ],
              ),
              Icon(Icons.keyboard_arrow_right, color: Colors.white60),  
            ],
          ),
        ),
      ),
    );
  }
}
