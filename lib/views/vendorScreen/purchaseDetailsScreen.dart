// ─────────────────────────────────────────────────────────────────────────────
//  PurchaseDetailScreen.dart
// ─────────────────────────────────────────────────────────────────────────────
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/purchasesProvider.dart';
import 'package:saletrack/models/purchaseModels/purchaseModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/vendorScreen/purchaseReturnScreen.dart';

class PurchaseDetailScreen extends StatefulWidget {
  final PurchaseModel purchase;
  const PurchaseDetailScreen({Key? key, required this.purchase})
    : super(key: key);

  @override
  State<PurchaseDetailScreen> createState() => _PurchaseDetailScreenState();
}

class _PurchaseDetailScreenState extends State<PurchaseDetailScreen> {
  final _paymentCtrl = TextEditingController();

  @override
  void dispose() {
    _paymentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final purchaseProv = Provider.of<PurchaseProvider>(context, listen: false);

    final bool canAddPayment =
        widget.purchase.paymentStatus != 'paid' &&
        widget.purchase.remainingAmount > 0;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: theme.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [
              // ───── Header ─────
              GlassContainer(padding: EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: GlassContainer(padding: EdgeInsets.all(10),
                        child: Icon(
                          Icons.keyboard_arrow_left,
                          color: theme.themeTextColor,
                        ),
                      ),
                    ),
                    // const SizedBox(width: 12),
                    Text(
                      'Purchase Details',
                      style: GoogleFonts.poppins(
                        color: theme.themeTextColor,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),


                    SizedBox(width: 40,)
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // ───── Main Card ─────
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GlassContainer(
                    borderRadius: 16,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Vendor & Invoice ──
                        _SectionTitle('Vendor Information', theme),
                        const SizedBox(height: 8),
                        _InfoRow('Name', widget.purchase.vendorName, theme),
                        _InfoRow('Phone', widget.purchase.vendorPhone, theme),
                        _InfoRow('GST', widget.purchase.vendorGst, theme),
                        _InfoRow(
                          'Address',
                          widget.purchase.vendorAddress,
                          theme,
                        ),

                        const Divider(height: 32),

                        // ── Dates ──
                        _SectionTitle('Dates', theme),
                        const SizedBox(height: 8),
                        _InfoRow(
                          'Order Date',
                          DateFormat(
                            'dd MMM yyyy',
                          ).format(widget.purchase.orderDate),
                          theme,
                        ),
                        _InfoRow(
                          'Purchase Date',
                          DateFormat(
                            'dd MMM yyyy',
                          ).format(widget.purchase.purchaseDate),
                          theme,
                        ),

                        const Divider(height: 32),

                        // ── Products ──
                        _SectionTitle(
                          'Products (${widget.purchase.products.length})',
                          theme,
                        ),
                        const SizedBox(height: 8),
                        ...widget.purchase.products.map((p) {
                          final name = p['name'] ?? '—';
                          final qty = p['quantity'] ?? '0';
                          final price = p['price'] ?? '0';
                          final total =
                              (double.tryParse(qty) ?? 0) *
                              (double.tryParse(price) ?? 0);
                          return _ProductRow(
                            name: name,
                            qty: qty,
                            price: price,
                            total: total,
                            theme: theme,
                          );
                        }).toList(),

                        const Divider(height: 32),

                        // ── Financial Summary ──
                        _SectionTitle('Financial Summary', theme),
                        const SizedBox(height: 8),
                        _AmountRow(
                          'Total Amount',
                          widget.purchase.totalAmount,
                          Colors.blue,
                          theme,
                        ),
                        _AmountRow(
                          'GST',
                          widget.purchase.totalGst,
                          Colors.purple,
                          theme,
                        ),
                        _AmountRow(
                          'Grand Total',
                          widget.purchase.grandTotal,
                          Colors.indigo,
                          theme,
                        ),
                        const Divider(height: 16),
                        _AmountRow(
                          'Paid',
                          widget.purchase.paidAmount,
                          Colors.green,
                          theme,
                        ),
                        _AmountRow(
                          'Remaining',
                          widget.purchase.remainingAmount,
                          Colors.orange,
                          theme,
                        ),

                        const SizedBox(height: 12),

                        // ── Payment Status Chip ──
                        Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: _statusColor(
                                widget.purchase.paymentStatus,
                              ).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: _statusColor(
                                  widget.purchase.paymentStatus,
                                ),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  _statusIcon(widget.purchase.paymentStatus),
                                  size: 16,
                                  color: _statusColor(
                                    widget.purchase.paymentStatus,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _statusText(widget.purchase.paymentStatus),
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: _statusColor(
                                      widget.purchase.paymentStatus,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── Add Payment (only if needed) ──
                        if (canAddPayment) ...[
                          const Divider(height: 32),
                          _SectionTitle('Add Payment', theme),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _paymentCtrl,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            style: TextStyle(color: theme.themeTextColor),
                            decoration: InputDecoration(
                              hintText:
                                  'Enter amount (max ${widget.purchase.remainingAmount.toStringAsFixed(0)})',
                              hintStyle: GoogleFonts.poppins(
                                color: theme.themeTextColor.withOpacity(0.5),
                              ),
                              prefixIcon: const Icon(LucideIcons.dollarSign),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: theme.themeTextColor,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              icon: const Icon(LucideIcons.circlePlus),
                              label: const Text('Add Payment'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                              ),
                              onPressed: () async {
                                final val =
                                    double.tryParse(_paymentCtrl.text.trim()) ??
                                    0;
                                if (val <= 0 ||
                                    val > widget.purchase.remainingAmount) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Enter a valid amount'),
                                    ),
                                  );
                                  return;
                                }
                                final ok = await purchaseProv.updatePayment(
                                  context,
                                  widget.purchase.id,
                                  val,
                                );
                                if (ok) {
                                  _paymentCtrl.clear();
                                  // refresh the UI
                                  setState(() {});
                                }
                              },
                            ),
                          ),
                        ],

                        const SizedBox(height: 20),

                        // ── Received By ──
                        _SectionTitle('Received By', theme),
                        const SizedBox(height: 8),
                        _InfoRow('Name', widget.purchase.receivedByName, theme),
                        _InfoRow(
                          'Phone',
                          widget.purchase.receivedByPhone,
                          theme,
                        ),

                        const SizedBox(height: 12),

                        // ── Notes ──
                        if (widget.purchase.notes.isNotEmpty) ...[
                          _SectionTitle('Notes', theme),
                          const SizedBox(height: 8),
                          Text(
                            widget.purchase.notes,
                            style: GoogleFonts.poppins(
                              color: theme.themeTextColor.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    CupertinoPageRoute(
                      builder: (context) =>
                          PurchaseReturnScreen(purchase: widget.purchase),
                    ),
                  );
                },
                child: GlassContainer(
                  margin: EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                  child: Center(
                    child: Text(
                      'Purchase Return',
                      style: TextStyle(
                        color: theme.themeTextColor,
                        fontSize: 16,
                      ),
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

  // ───── Helper Widgets ─────
  Color _statusColor(String status) {
    switch (status) {
      case 'paid':
        return Colors.green;
      case 'partial':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'paid':
        return LucideIcons.circleCheck;
      case 'partial':
        return LucideIcons.circleAlert;
      default:
        return LucideIcons.circleX;
    }
  }

  String _statusText(String status) {
    switch (status) {
      case 'paid':
        return 'Paid';
      case 'partial':
        return 'Partial';
      default:
        return 'Pending';
    }
  }
}

// ───── Re-usable Row Widgets ─────
class _SectionTitle extends StatelessWidget {
  final String text;
  final ThemeProvider theme;
  const _SectionTitle(this.text, this.theme);
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: theme.themeTextColor,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final ThemeProvider theme;
  const _InfoRow(this.label, this.value, this.theme);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: theme.themeTextColor.withOpacity(0.7),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: theme.themeTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  final String label;
  final double amount;
  final Color color;
  final ThemeProvider theme;
  const _AmountRow(this.label, this.amount, this.color, this.theme);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: theme.themeTextColor.withOpacity(0.7),
            ),
          ),
          Text(
            '${amount.toStringAsFixed(0)} SAR',
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  final String name;
  final String qty;
  final String price;
  final double total;
  final ThemeProvider theme;
  const _ProductRow({
    required this.name,
    required this.qty,
    required this.price,
    required this.total,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.themeTextColor.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: theme.themeTextColor,
              ),
            ),
          ),
          Expanded(
            child: Text(
              qty,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: theme.themeTextColor.withOpacity(0.8),
              ),
            ),
          ),
          Expanded(
            child: Text(
              price,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: theme.themeTextColor.withOpacity(0.8),
              ),
            ),
          ),
          Expanded(
            child: Text(
              total.toStringAsFixed(0),
              textAlign: TextAlign.end,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.indigo,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
