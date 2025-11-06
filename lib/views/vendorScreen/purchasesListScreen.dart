import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/purchasesProvider.dart';
import 'package:saletrack/controllers/vendorController/vendorProvider.dart';
import 'package:saletrack/models/purchaseModels/purchaseModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';
import 'package:saletrack/views/vendorScreen/addPurchaseScreen.dart';
import 'package:saletrack/views/vendorScreen/purchaseDetailsScreen.dart';
import 'package:saletrack/views/vendorScreen/purchaseReturnListScreen.dart';
import 'package:saletrack/views/vendorScreen/purchaseReturnScreen.dart';

class PurchasesListScreen extends StatefulWidget {
  static const routeName = '/purchases-list';
  const PurchasesListScreen({Key? key}) : super(key: key);

  @override
  State<PurchasesListScreen> createState() => _PurchasesListScreenState();
}

class _PurchasesListScreenState extends State<PurchasesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _filterStatus = 'all'; // all, paid, partial, pending

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final purchaseProvider = Provider.of<PurchaseProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          // color: Colors.transparent,
          gradient: themeProvider.themeGradientBGColor,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              GlassContainer(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),padding: EdgeInsets.all(6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: GlassContainer(padding: EdgeInsets.all(10),
                        child: Icon(
                          Icons.keyboard_arrow_left,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                    ),
                    
                    Text(
                      purchaseProvider.isPurchases?'Purchases':'Purchase Returns',
                      style: GoogleFonts.poppins(
                        color: themeProvider.themeTextColor,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    
                    const SizedBox(width: 40),
                  ],
                ),
              ),
PurchaseSelectionWidget(),
              // Search Bar

              purchaseProvider.isPurchaseReturns?
              Expanded(child: PurchaseReturnListScreen()):
              Expanded(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: GlassContainer(
                        borderRadius: 12,
                        padding: const EdgeInsets.all(0),
                        child: TextField(
                          controller: _searchController,
                          cursorColor: themeProvider.themeTextColor,
                          style: TextStyle(color: themeProvider.themeTextColor),
                          decoration: InputDecoration(
                            hintText: 'Search by vendor or invoice...',
                            hintStyle: GoogleFonts.poppins(
                              color: themeProvider.themeTextColor.withOpacity(0.5),
                            ),
                            prefixIcon: Icon(
                              LucideIcons.search,
                              color: themeProvider.themeTextColor,
                            ),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear),
                                    color: themeProvider.themeTextColor,
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() => _searchQuery = '');
                                    },
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
                        ),
                      ),
                    ),
                    
                    // Filter Chips
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _FilterChip(
                              label: 'All',
                              icon: LucideIcons.listFilter,
                              selected: _filterStatus == 'all',
                              onTap: () => setState(() => _filterStatus = 'all'),
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(width: 8),
                            _FilterChip(
                              label: 'Paid',
                              icon: LucideIcons.circleCheck,
                              color: Colors.green,
                              selected: _filterStatus == 'paid',
                              onTap: () => setState(() => _filterStatus = 'paid'),
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(width: 8),
                            _FilterChip(
                              label: 'Partial',
                              icon: LucideIcons.circleAlert,
                              color: Colors.orange,
                              selected: _filterStatus == 'partial',
                              onTap: () => setState(() => _filterStatus = 'partial'),
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(width: 8),
                            _FilterChip(
                              label: 'Pending',
                              icon: LucideIcons.circleX,
                              color: Colors.red,
                              selected: _filterStatus == 'pending',
                              onTap: () => setState(() => _filterStatus = 'pending'),
                              themeProvider: themeProvider,
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Purchases List
                    Expanded(
                      child: StreamBuilder<List<PurchaseModel>>(
                        stream: purchaseProvider.streamPurchases(),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator());
                          }
                    
                          if (!snapshot.hasData || snapshot.data!.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    LucideIcons.shoppingBag,
                                    size: 64,
                                    color: themeProvider.themeTextColor.withOpacity(0.3),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No purchases found',
                                    style: GoogleFonts.poppins(
                                      fontSize: 18,
                                      color: themeProvider.themeTextColor.withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                    
                          // Filter purchases based on search and status
                          final purchases = snapshot.data!.where((purchase) {
                            // Filter by search query
                            if (_searchQuery.isNotEmpty) {
                              final matchesSearch = purchase.vendorName.toLowerCase().contains(_searchQuery) ||
                                     purchase.invoiceNumber.toLowerCase().contains(_searchQuery);
                              if (!matchesSearch) return false;
                            }
                    
                            // Filter by status
                            if (_filterStatus != 'all') {
                              if (purchase.paymentStatus != _filterStatus) return false;
                            }
                    
                            return true;
                          }).toList();
                    
                          if (purchases.isEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    LucideIcons.searchX,
                                    size: 64,
                                    color: themeProvider.themeTextColor.withOpacity(0.3),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No matching purchases',
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      color: themeProvider.themeTextColor.withOpacity(0.6),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                    
                          // Summary Stats
                          final totalPurchases = purchases.length;
                          final totalAmount = purchases.fold<double>(
                            0,
                            (sum, purchase) => sum + purchase.grandTotal,
                          );
                          final totalPaid = purchases.fold<double>(
                            0,
                            (sum, purchase) => sum + purchase.paidAmount,
                          );
                          final totalRemaining = purchases.fold<double>(
                            0,
                            (sum, purchase) => sum + purchase.remainingAmount,
                          );
                    
                          return Column(
                            children: [
                              // Summary Cards
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: _SummaryCard(
                                        label: 'Total',
                                        value: '${totalAmount.toStringAsFixed(0)} SAR',
                                        icon: LucideIcons.shoppingCart,
                                        color: Colors.blue,
                                        themeProvider: themeProvider,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _SummaryCard(
                                        label: 'Paid',
                                        value: '${totalPaid.toStringAsFixed(0)} SAR',
                                        icon: LucideIcons.circleCheck,
                                        color: Colors.green,
                                        themeProvider: themeProvider,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _SummaryCard(
                                        label: 'Pending',
                                        value: '${totalRemaining.toStringAsFixed(0)} SAR',
                                        icon: LucideIcons.clock,
                                        color: Colors.orange,
                                        themeProvider: themeProvider,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                    
                              const SizedBox(height: 16),
                    
                              // Purchase List
                              Expanded(
                                child: ListView.builder(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  itemCount: purchases.length,
                                  itemBuilder: (context, index) {
                                    final purchase = purchases[index];
                                    return _PurchaseTile(
                                      purchase: purchase,
                                      themeProvider: themeProvider,
                                    );
                                  },
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

// Filter Chip Widget
class _FilterChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color? color;
  final bool selected;
  final VoidCallback onTap;
  final ThemeProvider themeProvider;

  const _FilterChip({
    required this.label,
    required this.icon,
    this.color,
    required this.selected,
    required this.onTap,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    final chipColor = color ?? Colors.blue;
    
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? chipColor.withOpacity(0.2)
              : themeProvider.themeTextColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? chipColor
                : themeProvider.themeTextColor.withOpacity(0.2),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? chipColor : themeProvider.themeTextColor.withOpacity(0.6),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                color: selected ? chipColor : themeProvider.themeTextColor.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Summary Card Widget
class _SummaryCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final ThemeProvider themeProvider;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      borderRadius: 12,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: themeProvider.themeTextColor.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: themeProvider.themeTextColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// Purchase Tile Widget
class _PurchaseTile extends StatelessWidget {
  final PurchaseModel purchase;
  final ThemeProvider themeProvider;

  const _PurchaseTile({
    required this.purchase,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) => PurchaseDetailScreen(purchase: purchase),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: GlassContainer(
          borderRadius: 12,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          purchase.vendorName,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          purchase.invoiceNumber,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: themeProvider.themeTextColor.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getStatusColor(purchase.paymentStatus).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _getStatusColor(purchase.paymentStatus).withOpacity(0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getStatusIcon(purchase.paymentStatus),
                          size: 14,
                          color: _getStatusColor(purchase.paymentStatus),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _getStatusText(purchase.paymentStatus),
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: _getStatusColor(purchase.paymentStatus),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              // Amount Section
              Row(
                children: [
                  Expanded(
                    child: _AmountChip(
                      label: 'Total',
                      amount: purchase.grandTotal,
                      color: Colors.blue,
                      themeProvider: themeProvider,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AmountChip(
                      label: 'Paid',
                      amount: purchase.paidAmount,
                      color: Colors.green,
                      themeProvider: themeProvider,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AmountChip(
                      label: 'Remaining',
                      amount: purchase.remainingAmount,
                      color: Colors.orange,
                      themeProvider: themeProvider,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Date and Items Info
              Row(
                children: [
                  Icon(
                    LucideIcons.calendar,
                    size: 14,
                    color: themeProvider.themeTextColor.withOpacity(0.6),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    DateFormat('dd MMM yyyy').format(purchase.purchaseDate),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    LucideIcons.package,
                    size: 14,
                    color: themeProvider.themeTextColor.withOpacity(0.6),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${purchase.products.length} items',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _getPaymentMethodIcon(purchase.paymentMethod),
                    size: 14,
                    color: themeProvider.themeTextColor.withOpacity(0.6),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _getPaymentMethodText(purchase.paymentMethod),
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'paid':
        return Colors.green;
      case 'partial':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'paid':
        return LucideIcons.circleCheck;
      case 'partial':
        return LucideIcons.circleAlert;
      default:
        return LucideIcons.circleX;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'paid':
        return 'Paid';
      case 'partial':
        return 'Partial';
      default:
        return 'Pending';
    }
  }

  IconData _getPaymentMethodIcon(String method) {
    switch (method) {
      case 'cash':
        return LucideIcons.banknote;
      case 'card':
        return LucideIcons.creditCard;
      case 'upi':
        return LucideIcons.smartphone;
      case 'bank_transfer':
        return LucideIcons.building;
      default:
        return LucideIcons.banknote;
    }
  }

  String _getPaymentMethodText(String method) {
    switch (method) {
      case 'cash':
        return 'Cash';
      case 'card':
        return 'Card';
      case 'upi':
        return 'UPI';
      case 'bank_transfer':
        return 'Bank';
      default:
        return 'Cash';
    }
  }
}

// Amount Chip Widget
class _AmountChip extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final ThemeProvider themeProvider;

  const _AmountChip({
    required this.label,
    required this.amount,
    required this.color,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: color.withOpacity(0.8),
            ),
          ),
          Text(
            '${amount.toStringAsFixed(0)}',
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}



class PurchaseSelectionWidget extends StatelessWidget {
  
  final double? fontSize;

  const PurchaseSelectionWidget({
    Key? key,

    this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    final languageProvider=Provider.of<LanguageProvider>(context);
    final purchaseProvider = Provider.of<PurchaseProvider>(context);

  
    final double textSize = fontSize ?? 14;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          // SALES
          Expanded(
            child: GestureDetector(
              onTap: () => purchaseProvider.selectPurchases(),
              child:purchaseProvider.isPurchases? GlassContainer(
                child: Center(
                  child: Text(
                    'Purchases',
                    style: GoogleFonts.poppins(
                      fontSize: textSize,
                      fontWeight: FontWeight.w500,
                      color: purchaseProvider.isPurchases ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                    ),
                  ),
                ),
              ):Center(
                child: Text(
                      'Purchases',
                      style: GoogleFonts.poppins(
                        fontSize: textSize,
                        fontWeight: FontWeight.w500,
                        color: purchaseProvider.isPurchases ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
              ),
            ),
          ),
            
          // SALES RETURN
          Expanded(
            child: GestureDetector(
              onTap: () => purchaseProvider.selectPurchaseReturn(),
              child:purchaseProvider.isPurchaseReturns? GlassContainer(
                child: Center(
                  child: Text(
                    'Purchase Returns',
                    style: GoogleFonts.poppins(
                      fontSize: textSize,
                      fontWeight: FontWeight.w500,
                      color: purchaseProvider.isPurchaseReturns ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                    ),
                  ),
                ),
              ):Center(
                child: Text(
                    'Purchase Returns',
                    style: GoogleFonts.poppins(
                      fontSize: textSize,
                      fontWeight: FontWeight.w500,
                      color: purchaseProvider.isPurchaseReturns ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                    ),
                  ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}