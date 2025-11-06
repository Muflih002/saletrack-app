import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/purchasesProvider.dart';
import 'package:saletrack/models/purchaseModels/orderModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class CreatePurchaseScreen extends StatefulWidget {
  final OrderModel order;
  const CreatePurchaseScreen({Key? key, required this.order}) : super(key: key);

  @override
  State<CreatePurchaseScreen> createState() => _CreatePurchaseScreenState();
}

class _CreatePurchaseScreenState extends State<CreatePurchaseScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<PurchaseProvider>(context, listen: false);
      provider.loadOrder(widget.order);
    });
  }

  @override
  Widget build(BuildContext context) {
    final purchaseCtrl = Provider.of<PurchaseProvider>(context);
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
              GlassContainer(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: themeProvider.themeTextColor,
                      ),
                    ),
                    Text(
                      'Create Purchase',
                      style: GoogleFonts.poppins(
                        color: themeProvider.themeTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 20),
                  ],
                ),
              ),

              // Invoice Preview Header
              Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade600, Colors.blue.shade800],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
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
                              'PURCHASE INVOICE',
                              style: GoogleFonts.poppins(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.order.invoiceNumber,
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
                            LucideIcons.fileText,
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
                              'Order Date',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.7),
                              ),
                            ),
                            Text(
                              DateFormat('dd MMM yyyy').format(widget.order.orderDate),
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
                              DateFormat('dd MMM yyyy').format(DateTime.now()),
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
                      // Vendor Information
                      Text(
                        'Vendor Details',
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
                              label: 'Vendor Name',
                              value: widget.order.vendorName,
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(height: 12),
                            _InfoRow(
                              icon: LucideIcons.phone,
                              label: 'Phone',
                              value: widget.order.vendorPhone,
                              themeProvider: themeProvider,
                            ),
                            if (widget.order.vendorGst.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              _InfoRow(
                                icon: LucideIcons.fileText,
                                label: 'GST No',
                                value: widget.order.vendorGst,
                                themeProvider: themeProvider,
                              ),
                            ],
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Products
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Products',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: themeProvider.themeTextColor,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${widget.order.products.length} items',
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      ...widget.order.products.asMap().entries.map((entry) {
                        final index = entry.key;
                        final product = entry.value;
                        return _ProductTile(
                          index: index,
                          product: product,
                          themeProvider: themeProvider,
                        );
                      }).toList(),

                      const SizedBox(height: 16),

                      // Order Summary
                      Text(
                        'Order Summary',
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
                              label: 'Subtotal',
                              value: '${widget.order.totalAmount.toStringAsFixed(2)} SAR',
                              themeProvider: themeProvider,
                            ),
                            const SizedBox(height: 8),
                            _SummaryRow(
                              label: 'GST',
                              value: '${widget.order.totalGst.toStringAsFixed(2)} SAR',
                              themeProvider: themeProvider,
                            ),
                            const Divider(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Grand Total',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                                Text(
                                  '${widget.order.grandTotal.toStringAsFixed(2)} SAR',
                                  style: GoogleFonts.poppins(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Payment Details
                      Text(
                        'Payment Details',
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
                            // Paid Amount
                            Text(
                              'Paid Amount',
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: themeProvider.themeTextColor.withOpacity(0.7),
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: purchaseCtrl.paidAmountCtrl,
                              keyboardType: TextInputType.number,
                              style: GoogleFonts.poppins(
                                color: themeProvider.themeTextColor,
                                fontSize: 16,
                              ),
                              cursorColor: themeProvider.themeTextColor,
                              decoration: InputDecoration(
                                hintText: 'Enter paid amount',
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
                              onChanged: (value) => purchaseCtrl.updatePaidAmount(value),
                            ),

                            const SizedBox(height: 16),

                            // Remaining Amount Display
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: purchaseCtrl.remainingAmount > 0
                                    ? Colors.orange.withOpacity(0.1)
                                    : Colors.green.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: purchaseCtrl.remainingAmount > 0
                                      ? Colors.orange.withOpacity(0.3)
                                      : Colors.green.withOpacity(0.3),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Remaining Amount',
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: purchaseCtrl.remainingAmount > 0
                                          ? Colors.orange.shade800
                                          : Colors.green.shade800,
                                    ),
                                  ),
                                  Text(
                                    '${purchaseCtrl.remainingAmount.toStringAsFixed(2)} SAR',
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: purchaseCtrl.remainingAmount > 0
                                          ? Colors.orange.shade800
                                          : Colors.green.shade800,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Payment Status
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: _getStatusColor(purchaseCtrl.paymentStatus)
                                    .withOpacity(0.2),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _getStatusIcon(purchaseCtrl.paymentStatus),
                                    size: 16,
                                    color: _getStatusColor(purchaseCtrl.paymentStatus),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _getStatusText(purchaseCtrl.paymentStatus),
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: _getStatusColor(purchaseCtrl.paymentStatus),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 16),

                            // Payment Method
                            Text(
                              'Payment Method',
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
                                _PaymentMethodChip(
                                  label: 'Cash',
                                  icon: LucideIcons.banknote,
                                  value: 'cash',
                                  selected: purchaseCtrl.paymentMethod == 'cash',
                                  onTap: () => purchaseCtrl.setPaymentMethod('cash'),
                                  themeProvider: themeProvider,
                                ),
                                _PaymentMethodChip(
                                  label: 'Card',
                                  icon: LucideIcons.creditCard,
                                  value: 'card',
                                  selected: purchaseCtrl.paymentMethod == 'card',
                                  onTap: () => purchaseCtrl.setPaymentMethod('card'),
                                  themeProvider: themeProvider,
                                ),
                                _PaymentMethodChip(
                                  label: 'UPI',
                                  icon: LucideIcons.smartphone,
                                  value: 'upi',
                                  selected: purchaseCtrl.paymentMethod == 'upi',
                                  onTap: () => purchaseCtrl.setPaymentMethod('upi'),
                                  themeProvider: themeProvider,
                                ),
                                _PaymentMethodChip(
                                  label: 'Bank Transfer',
                                  icon: LucideIcons.building,
                                  value: 'bank_transfer',
                                  selected: purchaseCtrl.paymentMethod == 'bank_transfer',
                                  onTap: () => purchaseCtrl.setPaymentMethod('bank_transfer'),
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
                        'Notes (Optional)',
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
                          controller: purchaseCtrl.notesCtrl,
                          maxLines: 3,
                          style: GoogleFonts.poppins(
                            color: themeProvider.themeTextColor,
                          ),
                          cursorColor: themeProvider.themeTextColor,
                          decoration: InputDecoration(
                            hintText: 'Add any additional notes...',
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

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Create Purchase Button
              Padding(
                padding: const EdgeInsets.all(16),
                child: InkWell(
                  onTap: purchaseCtrl.isLoading
                      ? null
                      : () async {
                          final success = await purchaseCtrl.createPurchase(context);
                          if (success) {
                            Navigator.pop(context);
                          }
                        },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.green.shade400, Colors.green.shade600],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: purchaseCtrl.isLoading
                        ? const Center(
                            child: CircularProgressIndicator(color: Colors.white),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                LucideIcons.check,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Create Purchase',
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
        return 'Fully Paid';
      case 'partial':
        return 'Partially Paid';
      default:
        return 'Pending';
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
        Icon(icon, size: 18, color: themeProvider.themeTextColor.withOpacity(0.6)),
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

class _ProductTile extends StatelessWidget {
  final int index;
  final Map<String, String> product;
  final ThemeProvider themeProvider;

  const _ProductTile({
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
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade400, Colors.blue.shade600],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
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
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: themeProvider.themeTextColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Qty: ${product['quantity']} × ${product['price']} SAR',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: themeProvider.themeTextColor.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '${product['lineGrand']} SAR',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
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

class _PaymentMethodChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final bool selected;
  final VoidCallback onTap;
  final ThemeProvider themeProvider;

  const _PaymentMethodChip({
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