import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/purchaseReturnProvider.dart';
import 'package:saletrack/models/purchaseModels/purchaseModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class PurchaseReturnScreen extends StatefulWidget {
  final PurchaseModel purchase;
  const PurchaseReturnScreen({Key? key, required this.purchase}) : super(key: key);

  @override
  State<PurchaseReturnScreen> createState() => _PurchaseReturnScreenState();
}

class _PurchaseReturnScreenState extends State<PurchaseReturnScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<PurchaseReturnProvider>(context, listen: false);
      provider.loadPurchase(widget.purchase);
    });
  }

  @override
  Widget build(BuildContext context) {
    final returnCtrl = Provider.of<PurchaseReturnProvider>(context);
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
              // Header
              GlassContainer(padding: EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: GlassContainer(padding: EdgeInsets.all(10),
                        child: Icon(
                          Icons.keyboard_arrow_left,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                    ),
                    Text(
                      'Purchase Return',
                      style: GoogleFonts.poppins(
                        color: themeProvider.themeTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              // Return Header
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
                              widget.purchase.invoiceNumber,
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
                              'Vendor',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              widget.purchase.vendorName,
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
                              'Purchase Date',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              DateFormat('dd MMM yyyy').format(widget.purchase.purchaseDate),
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
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Return Reason
                      Text(
                        'Return Reason',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _ReasonChip(
                            label: 'Damaged',
                            icon: LucideIcons.triangleAlert,
                            value: 'damaged',
                            selected: returnCtrl.returnReason == 'damaged',
                            onTap: () => returnCtrl.setReturnReason('damaged'),
                            themeProvider: themeProvider,
                          ),
                          _ReasonChip(
                            label: 'Defective',
                            icon: LucideIcons.circleX,
                            value: 'defective',
                            selected: returnCtrl.returnReason == 'defective',
                            onTap: () => returnCtrl.setReturnReason('defective'),
                            themeProvider: themeProvider,
                          ),
                          _ReasonChip(
                            label: 'Wrong Item',
                            icon: LucideIcons.shuffle,
                            value: 'wrong_item',
                            selected: returnCtrl.returnReason == 'wrong_item',
                            onTap: () => returnCtrl.setReturnReason('wrong_item'),
                            themeProvider: themeProvider,
                          ),
                          _ReasonChip(
                            label: 'Expired',
                            icon: LucideIcons.clock,
                            value: 'expired',
                            selected: returnCtrl.returnReason == 'expired',
                            onTap: () => returnCtrl.setReturnReason('expired'),
                            themeProvider: themeProvider,
                          ),
                          _ReasonChip(
                            label: 'Other',
                            icon: Icons.more_horiz,
                            value: 'other',
                            selected: returnCtrl.returnReason == 'other',
                            onTap: () => returnCtrl.setReturnReason('other'),
                            themeProvider: themeProvider,
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Products to Return
                      Text(
                        'Select Products to Return',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 8),

                      ...returnCtrl.returnProducts.asMap().entries.map((entry) {
                        final index = entry.key;
                        final product = entry.value;
                        return _ReturnProductTile(
                          index: index,
                          product: product,
                          themeProvider: themeProvider,
                          onQuantityChanged: (qty) {
                            returnCtrl.updateReturnQuantity(index, qty);
                          },
                        );
                      }).toList(),

                      const SizedBox(height: 16),

                      // Return Summary
                      if (returnCtrl.totalReturnAmount > 0) ...[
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
                                value: '${returnCtrl.returnAmount.toStringAsFixed(2)} SAR',
                                themeProvider: themeProvider,
                              ),
                              const SizedBox(height: 8),
                              _SummaryRow(
                                label: 'GST',
                                value: '${returnCtrl.returnGst.toStringAsFixed(2)} SAR',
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
                                    '${returnCtrl.totalReturnAmount.toStringAsFixed(2)} SAR',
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Refund Amount
                              Text(
                                'Refund Amount',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: themeProvider.themeTextColor.withOpacity(0.7),
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextFormField(
                                controller: returnCtrl.refundAmountCtrl,
                                keyboardType: TextInputType.number,
                                style: GoogleFonts.poppins(
                                  color: themeProvider.themeTextColor,
                                  fontSize: 16,
                                ),
                                cursorColor: themeProvider.themeTextColor,
                                decoration: InputDecoration(
                                  hintText: 'Enter refund amount',
                                  hintStyle: GoogleFonts.poppins(
                                    color: themeProvider.themeTextColor.withOpacity(0.5),
                                  ),
                                  prefixIcon: Icon(
                                    LucideIcons.dollarSign,
                                    color: themeProvider.themeTextColor,
                                  ),
                                  suffixText: 'SAR',
                                  suffixStyle: GoogleFonts.poppins(
                                    color: themeProvider.themeTextColor.withOpacity(0.7),
                                  ),
                                  filled: true,
                                  fillColor: themeProvider.themeTextColor.withOpacity(0.05),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                onChanged: (value) => returnCtrl.updateRefundAmount(value),
                              ),

                              const SizedBox(height: 16),

                              // Refund Status
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(returnCtrl.refundStatus)
                                      .withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _getStatusIcon(returnCtrl.refundStatus),
                                      size: 16,
                                      color: _getStatusColor(returnCtrl.refundStatus),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      _getStatusText(returnCtrl.refundStatus),
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: _getStatusColor(returnCtrl.refundStatus),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Refund Method
                              Text(
                                'Refund Method',
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: themeProvider.themeTextColor.withOpacity(0.7),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  _RefundMethodChip(
                                    label: 'Cash',
                                    icon: LucideIcons.banknote,
                                    value: 'cash',
                                    selected: returnCtrl.refundMethod == 'cash',
                                    onTap: () => returnCtrl.setRefundMethod('cash'),
                                    themeProvider: themeProvider,
                                  ),
                                  _RefundMethodChip(
                                    label: 'Card',
                                    icon: LucideIcons.creditCard,
                                    value: 'card',
                                    selected: returnCtrl.refundMethod == 'card',
                                    onTap: () => returnCtrl.setRefundMethod('card'),
                                    themeProvider: themeProvider,
                                  ),
                                  _RefundMethodChip(
                                    label: 'UPI',
                                    icon: LucideIcons.smartphone,
                                    value: 'upi',
                                    selected: returnCtrl.refundMethod == 'upi',
                                    onTap: () => returnCtrl.setRefundMethod('upi'),
                                    themeProvider: themeProvider,
                                  ),
                                  _RefundMethodChip(
                                    label: 'Bank Transfer',
                                    icon: LucideIcons.building,
                                    value: 'bank_transfer',
                                    selected: returnCtrl.refundMethod == 'bank_transfer',
                                    onTap: () => returnCtrl.setRefundMethod('bank_transfer'),
                                    themeProvider: themeProvider,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Notes
                        Text(
                          'Additional Notes',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        GlassContainer(
                          borderRadius: 12,
                          padding: const EdgeInsets.all(0),
                          child: TextFormField(
                            controller: returnCtrl.notesCtrl,
                            maxLines: 3,
                            style: GoogleFonts.poppins(
                              color: themeProvider.themeTextColor,
                            ),
                            cursorColor: themeProvider.themeTextColor,
                            decoration: InputDecoration(
                              hintText: 'Add any additional notes about the return...',
                              hintStyle: GoogleFonts.poppins(
                                color: themeProvider.themeTextColor.withOpacity(0.5),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Create Return Button
              if (returnCtrl.totalReturnAmount > 0)
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: InkWell(
                    onTap: returnCtrl.isLoading
                        ? null
                        : () async {
                            final success = await returnCtrl.createPurchaseReturn(context);
                            if (success) {
                              Navigator.pop(context);
                            }
                          },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.red.shade400, Colors.red.shade600],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: returnCtrl.isLoading
                          ? const Center(
                              child: CircularProgressIndicator(color: Colors.white),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                               Icon(
                                  LucideIcons.rotateCw,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Process Return',
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'partial':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'completed':
        return LucideIcons.circleCheck;
      case 'partial':
        return LucideIcons.circleAlert;
      default:
        return LucideIcons.circleX;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'completed':
        return 'Fully Refunded';
      case 'partial':
        return 'Partially Refunded';
      default:
        return 'Pending Refund';
    }
  }
}

// Helper Widgets
class _ReasonChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final bool selected;
  final VoidCallback onTap;
  final ThemeProvider themeProvider;

  const _ReasonChip({
    required this.label,
    required this.icon,
    required this.value,
    required this.selected,
    required this.onTap,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? Colors.red.withOpacity(0.2)
              : themeProvider.themeTextColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? Colors.red : themeProvider.themeTextColor.withOpacity(0.2),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? Colors.red : themeProvider.themeTextColor.withOpacity(0.6),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                color: selected ? Colors.red : themeProvider.themeTextColor.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReturnProductTile extends StatelessWidget {
  final int index;
  final Map<String, dynamic> product;
  final ThemeProvider themeProvider;
  final Function(int) onQuantityChanged;

  const _ReturnProductTile({
    required this.index,
    required this.product,
    required this.themeProvider,
    required this.onQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    final returnQty = product['returnQuantity'] as int;
    final originalQty = product['originalQuantity'] as int;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GlassContainer(
        borderRadius: 12,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product['productName'].toString(),
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Code: ${product['itemCode']}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: themeProvider.themeTextColor.withOpacity(0.6),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Available: $originalQty items',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: themeProvider.themeTextColor.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  'Return Quantity:',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: themeProvider.themeTextColor.withOpacity(0.7),
                  ),
                ),
                const Spacer(),
                Container(
                  decoration: BoxDecoration(
                    color: themeProvider.themeTextColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove, size: 18),
                        onPressed: () => onQuantityChanged(returnQty - 1),
                        color: themeProvider.themeTextColor,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          returnQty.toString(),
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, size: 18),
                        onPressed: () => onQuantityChanged(returnQty + 1),
                        color: themeProvider.themeTextColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (returnQty > 0) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Return Amount:',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.red.shade800,
                      ),
                    ),
                    Text(
                      '${(returnQty * (product['price'] as double)).toStringAsFixed(2)} SAR',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final ThemeProvider themeProvider;

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.themeProvider,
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
            color: themeProvider.themeTextColor,
          ),
        ),
      ],
    );
  }
}

class _RefundMethodChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final bool selected;
  final VoidCallback onTap;
  final ThemeProvider themeProvider;

  const _RefundMethodChip({
    required this.label,
    required this.icon,
    required this.value,
    required this.selected,
    required this.onTap,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected
              ? Colors.blue.withOpacity(0.2)
              : themeProvider.themeTextColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected
                ? Colors.blue
                : themeProvider.themeTextColor.withOpacity(0.2),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected ? Colors.blue : themeProvider.themeTextColor.withOpacity(0.6),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                color: selected ? Colors.blue : themeProvider.themeTextColor.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}