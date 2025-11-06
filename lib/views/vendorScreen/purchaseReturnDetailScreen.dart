import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/models/purchaseModels/purchaseReturnModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class PurchaseReturnDetailScreen extends StatelessWidget {
  final PurchaseReturnModel returnItem;
  const PurchaseReturnDetailScreen({Key? key, required this.returnItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          gradient: themeProvider.themeGradientBGColor,
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 8,),
              // Header
              GlassContainer(padding: EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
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
                    Expanded(
                      child: Text(
                        'Return Details',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: themeProvider.themeTextColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              // Return Invoice Header
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.red.shade600, Colors.red.shade800],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'RETURN INVOICE',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              returnItem.returnInvoiceNumber,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            LucideIcons.rotateCw,
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Divider(color: Colors.white.withOpacity(0.3)),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Original Invoice',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              returnItem.invoiceNumber,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Return Date',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              DateFormat('dd MMM yyyy').format(returnItem.returnDate),
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Return Status & Reason
                      Row(
                        children: [
                          Expanded(
                            child: GlassContainer(
                              borderRadius: 12,
                              child: Column(
                                children: [
                                  Text(
                                    'Refund Status',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: themeProvider.themeTextColor.withOpacity(0.6),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: _getRefundStatusColor(returnItem.refundStatus)
                                          .withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          _getRefundStatusIcon(returnItem.refundStatus),
                                          size: 16,
                                          color: _getRefundStatusColor(returnItem.refundStatus),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          _getRefundStatusText(returnItem.refundStatus),
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: _getRefundStatusColor(returnItem.refundStatus),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GlassContainer(
                              borderRadius: 12,
                              child: Column(
                                children: [
                                  Text(
                                    'Return Reason',
                                    style: GoogleFonts.poppins(
                                      fontSize: 12,
                                      color: themeProvider.themeTextColor.withOpacity(0.6),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: _getReasonColor(returnItem.returnReason)
                                          .withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          _getReasonIcon(returnItem.returnReason),
                                          size: 16,
                                          color: _getReasonColor(returnItem.returnReason),
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          _getReasonText(returnItem.returnReason),
                                          style: GoogleFonts.poppins(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: _getReasonColor(returnItem.returnReason),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Vendor Information
                      Text(
                        'Vendor Information',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _InfoRow(
                              icon: LucideIcons.user,
                              label: 'Name',
                              value: returnItem.vendorName,
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(height: 12),
                            _InfoRow(
                              icon: LucideIcons.phone,
                              label: 'Phone',
                              value: returnItem.vendorPhone,
                              themeProvider: themeProvider,
                            ),
                            if (returnItem.vendorGst.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              _InfoRow(
                                icon: LucideIcons.fileText,
                                label: 'GST No',
                                value: returnItem.vendorGst,
                                themeProvider: themeProvider,
                              ),
                            ],
                            const SizedBox(height: 12),
                            _InfoRow(
                              icon: LucideIcons.mapPin,
                              label: 'Address',
                              value: returnItem.vendorAddress,
                              themeProvider: themeProvider,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Returned Products
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Returned Products',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: themeProvider.themeTextColor,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${returnItem.returnedProducts.length} items',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      ...returnItem.returnedProducts.asMap().entries.map((entry) {
                        final index = entry.key;
                        final product = entry.value;
                        return _ReturnedProductTile(
                          index: index,
                          product: product,
                          themeProvider: themeProvider,
                        );
                      }).toList(),

                      const SizedBox(height: 16),

                      // Return Summary
                      Text(
                        'Return Summary',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _SummaryRow(
                              label: 'Return Amount',
                              value: '${returnItem.returnAmount.toStringAsFixed(2)} SAR',
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(height: 8),
                            _SummaryRow(
                              label: 'GST',
                              value: '${returnItem.returnGst.toStringAsFixed(2)} SAR',
                              themeProvider: themeProvider,
                            ),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Return',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                                Text(
                                  '${returnItem.totalReturnAmount.toStringAsFixed(2)} SAR',
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Refund Details
                      Text(
                        'Refund Details',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _SummaryRow(
                              label: 'Refund Amount',
                              value: '${returnItem.refundAmount.toStringAsFixed(2)} SAR',
                              themeProvider: themeProvider,
                              valueColor: Colors.green,
                            ),
                            const SizedBox(height: 8),
                            _SummaryRow(
                              label: 'Remaining Balance',
                              value: '${(returnItem.totalReturnAmount - returnItem.refundAmount).toStringAsFixed(2)} SAR',
                              themeProvider: themeProvider,
                              valueColor: Colors.orange,
                            ),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Refund Method',
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    color: themeProvider.themeTextColor.withOpacity(0.7),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        _getRefundMethodIcon(returnItem.refundMethod),
                                        size: 16,
                                        color: Colors.blue,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        _getRefundMethodText(returnItem.refundMethod),
                                        style: GoogleFonts.poppins(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Dates Information
                      Text(
                        'Timeline',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _InfoRow(
                              icon: LucideIcons.shoppingCart,
                              label: 'Original Purchase Date',
                              value: DateFormat('dd MMM yyyy, hh:mm a').format(returnItem.originalPurchaseDate),
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(height: 12),
                            _InfoRow(
                              icon: LucideIcons.rotateCw,
                              label: 'Return Date',
                              value: DateFormat('dd MMM yyyy, hh:mm a').format(returnItem.returnDate),
                              themeProvider: themeProvider,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Notes
                      if (returnItem.notes.isNotEmpty) ...[
                        Text(
                          'Notes',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        GlassContainer(
                          borderRadius: 12,
                          child: Text(
                            returnItem.notes,
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              color: themeProvider.themeTextColor,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],

                      // Processed By
                      Text(
                        'Processed By',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _InfoRow(
                              icon: LucideIcons.user,
                              label: 'Name',
                              value: returnItem.processedByName,
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(height: 12),
                            _InfoRow(
                              icon: LucideIcons.phone,
                              label: 'Phone',
                              value: returnItem.processedByPhone,
                              themeProvider: themeProvider,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
        return 'Fully Refunded';
      case 'partial':
        return 'Partially Refunded';
      default:
        return 'Pending Refund';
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
        return 'Bank Transfer';
      default:
        return 'Cash';
    }
  }
}

// Helper Widgets
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final ThemeProvider themeProvider;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: themeProvider.themeTextColor.withOpacity(0.6),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: themeProvider.themeTextColor.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: themeProvider.themeTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReturnedProductTile extends StatelessWidget {
  final int index;
  final Map<String, String> product;
  final ThemeProvider themeProvider;

  const _ReturnedProductTile({
    required this.index,
    required this.product,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        borderRadius: 12,
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red.shade400, Colors.red.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['productName'] ?? '',
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: themeProvider.themeTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Code: ${product['itemCode'] ?? ''}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildInfoChip(
                        'Qty: ${product['returnQuantity']}',
                        LucideIcons.package,
                        themeProvider,
                      ),
                      const SizedBox(width: 8),
                      _buildInfoChip(
                        '${product['price']} SAR',
                        LucideIcons.tag,
                        themeProvider,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.red.withOpacity(0.4)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(LucideIcons.receipt, size: 14, color: Colors.red),
                        const SizedBox(width: 4),
                        Text(
                          'Return: ${product['lineGrand']} SAR',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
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
    );
  }

  Widget _buildInfoChip(String label, IconData icon, ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: themeProvider.themeTextColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: themeProvider.themeTextColor.withOpacity(0.6)),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: themeProvider.themeTextColor.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final ThemeProvider themeProvider;
  final Color? valueColor;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.themeProvider,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: themeProvider.themeTextColor.withOpacity(0.7),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: valueColor ?? themeProvider.themeTextColor,
          ),
        ),
      ],
    );
  }
}