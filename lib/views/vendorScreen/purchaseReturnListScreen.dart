import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/purchaseReturnProvider.dart';
import 'package:saletrack/models/purchaseModels/purchaseReturnModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/vendorScreen/purchaseReturnDetailScreen.dart';

class PurchaseReturnListScreen extends StatefulWidget {
  static const routeName = '/purchase-returns-list';
  const PurchaseReturnListScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseReturnListScreen> createState() => _PurchaseReturnListScreenState();
}

class _PurchaseReturnListScreenState extends State<PurchaseReturnListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _filterStatus = 'all'; // all, completed, partial, pending
  String _filterReason = 'all'; // all, damaged, defective, wrong_item, expired, other

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final returnProvider = Provider.of<PurchaseReturnProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          gradient: themeProvider.themeGradientBGColor,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              // GlassContainer(
              //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       InkWell(
              //         onTap: () => Navigator.pop(context),
              //         child: Icon(
              //           Icons.keyboard_arrow_left,
              //           color: themeProvider.themeTextColor,
              //         ),
              //       ),
              //       Text(
              //         'Purchase Returns',
              //         style: GoogleFonts.poppins(
              //           color: themeProvider.themeTextColor,
              //           fontSize: 17,
              //           fontWeight: FontWeight.w600,
              //         ),
              //       ),
              //       const SizedBox(width: 20),
              //     ],
              //   ),
              // ),

              // Search Bar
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

              // Refund Status Filter Chips
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Refund Status',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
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
                            label: 'Completed',
                            icon: LucideIcons.circleCheck,
                            color: Colors.green,
                            selected: _filterStatus == 'completed',
                            onTap: () => setState(() => _filterStatus = 'completed'),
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
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Return Reason Filter Chips
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Return Reason',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterChip(
                            label: 'All',
                            icon: LucideIcons.listFilter,
                            selected: _filterReason == 'all',
                            onTap: () => setState(() => _filterReason = 'all'),
                            themeProvider: themeProvider,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Damaged',
                            icon: LucideIcons.triangleAlert,
                            color: Colors.red,
                            selected: _filterReason == 'damaged',
                            onTap: () => setState(() => _filterReason = 'damaged'),
                            themeProvider: themeProvider,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Defective',
                            icon: LucideIcons.circleX,
                            color: Colors.orange,
                            selected: _filterReason == 'defective',
                            onTap: () => setState(() => _filterReason = 'defective'),
                            themeProvider: themeProvider,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Wrong Item',
                            icon: LucideIcons.shuffle,
                            color: Colors.purple,
                            selected: _filterReason == 'wrong_item',
                            onTap: () => setState(() => _filterReason = 'wrong_item'),
                            themeProvider: themeProvider,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Expired',
                            icon: LucideIcons.clock,
                            color: Colors.brown,
                            selected: _filterReason == 'expired',
                            onTap: () => setState(() => _filterReason = 'expired'),
                            themeProvider: themeProvider,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Other',
                            icon: Icons.more_horiz,
                            color: Colors.grey,
                            selected: _filterReason == 'other',
                            onTap: () => setState(() => _filterReason = 'other'),
                            themeProvider: themeProvider,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Returns List
              Expanded(
                child: StreamBuilder<List<PurchaseReturnModel>>(
                  stream: returnProvider.streamPurchaseReturns(),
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
                              LucideIcons.rotateCw,
                              size: 64,
                              color: themeProvider.themeTextColor.withOpacity(0.3),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No returns found',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                color: themeProvider.themeTextColor.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    // Filter returns based on search, status, and reason
                    final returns = snapshot.data!.where((returnItem) {
                      // Filter by search query
                      if (_searchQuery.isNotEmpty) {
                        final matchesSearch = returnItem.vendorName.toLowerCase().contains(_searchQuery) ||
                               returnItem.invoiceNumber.toLowerCase().contains(_searchQuery) ||
                               returnItem.returnInvoiceNumber.toLowerCase().contains(_searchQuery);
                        if (!matchesSearch) return false;
                      }

                      // Filter by refund status
                      if (_filterStatus != 'all') {
                        if (returnItem.refundStatus != _filterStatus) return false;
                      }

                      // Filter by return reason
                      if (_filterReason != 'all') {
                        if (returnItem.returnReason != _filterReason) return false;
                      }

                      return true;
                    }).toList();

                    if (returns.isEmpty) {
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
                              'No matching returns',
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
                    final totalReturns = returns.length;
                    final totalReturnAmount = returns.fold<double>(
                      0,
                      (sum, returnItem) => sum + returnItem.totalReturnAmount,
                    );
                    final totalRefunded = returns.fold<double>(
                      0,
                      (sum, returnItem) => sum + returnItem.refundAmount,
                    );
                    final pendingRefund = totalReturnAmount - totalRefunded;

                    return Column(
                      children: [
                        // Summary Cards
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: _SummaryCard(
                                  label: 'Total Returns',
                                  value: '${totalReturnAmount.toStringAsFixed(0)} SAR',
                                  icon: LucideIcons.rotateCw,
                                  color: Colors.red,
                                  themeProvider: themeProvider,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _SummaryCard(
                                  label: 'Refunded',
                                  value: '${totalRefunded.toStringAsFixed(0)} SAR',
                                  icon: LucideIcons.circleCheck,
                                  color: Colors.green,
                                  themeProvider: themeProvider,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _SummaryCard(
                                  label: 'Pending',
                                  value: '${pendingRefund.toStringAsFixed(0)} SAR',
                                  icon: LucideIcons.clock,
                                  color: Colors.orange,
                                  themeProvider: themeProvider,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Returns List
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: returns.length,
                            itemBuilder: (context, index) {
                              final returnItem = returns[index];
                              return _ReturnTile(
                                returnItem: returnItem,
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
              size: 14,
              color: selected ? chipColor : themeProvider.themeTextColor.withOpacity(0.6),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 11,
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

// Return Tile Widget
class _ReturnTile extends StatelessWidget {
  final PurchaseReturnModel returnItem;
  final ThemeProvider themeProvider;

  const _ReturnTile({
    required this.returnItem,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) => PurchaseReturnDetailScreen(returnItem: returnItem),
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
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          returnItem.vendorName,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              LucideIcons.fileText,
                              size: 12,
                              color: themeProvider.themeTextColor.withOpacity(0.6),
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                returnItem.returnInvoiceNumber,
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: themeProvider.themeTextColor.withOpacity(0.6),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: _getRefundStatusColor(returnItem.refundStatus).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: _getRefundStatusColor(returnItem.refundStatus).withOpacity(0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getRefundStatusIcon(returnItem.refundStatus),
                          size: 12,
                          color: _getRefundStatusColor(returnItem.refundStatus),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _getRefundStatusText(returnItem.refundStatus),
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _getRefundStatusColor(returnItem.refundStatus),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Return Reason Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _getReasonColor(returnItem.returnReason).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: _getReasonColor(returnItem.returnReason).withOpacity(0.3),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _getReasonIcon(returnItem.returnReason),
                      size: 12,
                      color: _getReasonColor(returnItem.returnReason),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _getReasonText(returnItem.returnReason),
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _getReasonColor(returnItem.returnReason),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Amount Section
              Row(
                children: [
                  Expanded(
                    child: _AmountChip(
                      label: 'Return',
                      amount: returnItem.totalReturnAmount,
                      color: Colors.red,
                      themeProvider: themeProvider,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AmountChip(
                      label: 'Refunded',
                      amount: returnItem.refundAmount,
                      color: Colors.green,
                      themeProvider: themeProvider,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _AmountChip(
                      label: 'Balance',
                      amount: returnItem.totalReturnAmount - returnItem.refundAmount,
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
                    DateFormat('dd MMM yyyy').format(returnItem.returnDate),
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
                    '${returnItem.returnedProducts.length} items',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    _getRefundMethodIcon(returnItem.refundMethod),
                    size: 14,
                    color: themeProvider.themeTextColor.withOpacity(0.6),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _getRefundMethodText(returnItem.refundMethod),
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

  Color _getRefundStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'partial':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _getRefundStatusIcon(String status) {
    switch (status) {
      case 'completed':
        return LucideIcons.circleCheck;
      case 'partial':
        return LucideIcons.circleAlert;
      default:
        return LucideIcons.circleX;
    }
  }

  String _getRefundStatusText(String status) {
    switch (status) {
      case 'completed':
        return 'Refunded';
      case 'partial':
        return 'Partial';
      default:
        return 'Pending';
    }
  }

  Color _getReasonColor(String reason) {
    switch (reason) {
      case 'damaged':
        return Colors.red;
      case 'defective':
        return Colors.orange;
      case 'wrong_item':
        return Colors.purple;
      case 'expired':
        return Colors.brown;
      default:
        return Colors.grey;
    }
  }

  IconData _getReasonIcon(String reason) {
    switch (reason) {
      case 'damaged':
        return LucideIcons.triangleAlert;
      case 'defective':
        return LucideIcons.circleX;
      case 'wrong_item':
        return LucideIcons.shuffle;
      case 'expired':
        return LucideIcons.clock;
      default:
        return Icons.more_horiz;
    }
  }

  String _getReasonText(String reason) {
    switch (reason) {
      case 'damaged':
        return 'Damaged';
      case 'defective':
        return 'Defective';
      case 'wrong_item':
        return 'Wrong Item';
      case 'expired':
        return 'Expired';
      default:
        return 'Other';
    }
  }

  IconData _getRefundMethodIcon(String method) {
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

  String _getRefundMethodText(String method) {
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