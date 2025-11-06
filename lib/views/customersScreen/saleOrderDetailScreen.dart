import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/customerController/saleOrderProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/models/customersModels/orderModel.dart';
import 'package:saletrack/views/customersScreen/addSaleScreen.dart';
import 'package:saletrack/views/customersScreen/editSaleOrder.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class SaleOrderDetailScreen extends StatelessWidget {
  final OrderModel order;
  const SaleOrderDetailScreen({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final provider = Provider.of<AddSaleOrderProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              GlassContainer(padding: EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                        'Order Details',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: themeProvider.themeTextColor,
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    GlassContainer(padding: EdgeInsets.all(0),
                      child: IconButton(
                        icon: Icon(
                          LucideIcons.trash2,
                          color: themeProvider.themeTextColor,
                        ),
                        onPressed: () =>
                            _showDeleteDialog(context, provider, order.id),
                      ),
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
                      // Invoice Number & Date
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Invoice Number',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: themeProvider.themeTextColor
                                        .withOpacity(0.7),
                                  ),
                                ),
                                Text(
                                  order.invoiceNumber,
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Order Date',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: themeProvider.themeTextColor
                                        .withOpacity(0.7),
                                  ),
                                ),
                                Text(
                                  DateFormat(
                                    'dd MMM yyyy, hh:mm a',
                                  ).format(order.orderDate),
                                  style: GoogleFonts.poppins(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Order Status',
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: themeProvider.themeTextColor
                                        .withOpacity(0.6),
                                  ),
                                ),

                                Container(
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: order.isSaled == false
                                            ? Colors.amberAccent.withOpacity(
                                                0.15,
                                              )
                                            : Colors.green.withOpacity(
                                                0.15,
                                              ), // shadow color
                                        spreadRadius:
                                            1, // how wide the shadow spreads
                                        blurRadius:
                                            10, // how soft the shadow is
                                        offset: Offset(
                                          0,
                                          0,
                                        ), // horizontal and vertical offset
                                      ),
                                    ],
                                  ),
                                  child: order.isSaled == false
                                      ? Text(
                                          'Pending',
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.amberAccent[700],
                                          ),
                                        )
                                      : Text(
                                          'Delivered',
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.green,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Vendor Information
                      Padding(
                        padding: const EdgeInsets.only(left:  8.0),
                        child: Text(
                          'Vendor Information',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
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
                              value: order.customerName,
                              themeProvider: themeProvider,
                            ),
                            _InfoRow(
                              icon: LucideIcons.phone,
                              label: 'Phone',
                              value: order.customerPhone,
                              themeProvider: themeProvider,
                            ),
                            if (order.customerGst.isNotEmpty)
                              _InfoRow(
                                icon: LucideIcons.fileText,
                                label: 'GST No',
                                value: order.customerGst,
                                themeProvider: themeProvider,
                              ),
                            _InfoRow(
                              icon: LucideIcons.mapPin,
                              label: 'Address',
                              value:
                                  '${order.customerRoad}, ${order.customerCity}\n${order.customerDistrict}, ${order.customerState} - ${order.customerPin}',
                              themeProvider: themeProvider,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Products
                      Padding(
                        padding: const EdgeInsets.only(left:  8.0),
                        child: Text(
                          'Products (${order.products.length})',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      ...order.products.asMap().entries.map((entry) {
                        final index = entry.key;
                        final product = entry.value;
                        return _ProductTile(
                          index: index,
                          product: product,
                          themeProvider: themeProvider,
                        );
                      }).toList(),

                      const SizedBox(height: 12),

                      // Order Summary
                      Padding(
                        padding: const EdgeInsets.only(left:  8.0),
                        child: Text(
                          'Order Summary',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _SummaryRow(
                              label: 'Subtotal',
                              value: ' ${order.totalAmount.toStringAsFixed(2)}',
                              themeProvider: themeProvider,
                            ),
                            _SummaryRow(
                              label: 'GST',
                              value: ' ${order.totalGst.toStringAsFixed(2)}',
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

                                Row(
                                  children: [
                                    Icon(
                                      LucideIcons.saudiRiyal600,
                                      color: Colors.green,
                                      size: 19,
                                    ),
                                    Text(
                                      ' ${order.grandTotal.toStringAsFixed(2)}',
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Added By Information
                      Padding(
                        padding: const EdgeInsets.only(left:  8.0),
                        child: Text(
                          'Order Information',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        borderRadius: 12,
                        child: Column(
                          children: [
                            _InfoRow(
                              icon: LucideIcons.user,
                              label: 'Added By',
                              value: order.addedByName,
                              themeProvider: themeProvider,
                            ),
                            _InfoRow(
                              icon: LucideIcons.phone,
                              label: 'Phone',
                              value: order.addedByPhone,
                              themeProvider: themeProvider,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

             order.isSaled==false? Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) =>
                                  EditSaleOrderScreen(order: order),
                            ),
                          );
                        },
                        child: GlassContainer(
                         
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                LucideIcons.pencil,
                                color: themeProvider.themeTextColor,
                              ),
                              Text(
                                '  Edit',
                                style: GoogleFonts.poppins(fontSize: 16,
                                fontWeight: FontWeight.w500,
                                  color: themeProvider.themeTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 16,),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) =>
                                  CreateSaleScreen(order: order),
                            ),
                          );
                        },
                        child: GlassContainer(
                          child: Center(child: Text('Go To Purchase',style: GoogleFonts.poppins(fontSize: 16,
                                fontWeight: FontWeight.w500,
                                  color: themeProvider.themeTextColor,
                                ),)),
                        ),
                      ),
                    ),
                  ],
                ),
              ):SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
void _showDeleteDialog(
  BuildContext context,
  AddSaleOrderProvider provider,
  String id,
) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Delete Customer?'),
      content: const Text('This action cannot be undone.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            Navigator.pop(ctx);
            provider.deleteOrder(context, id);
            Navigator.pop(context); // Back to list
          },
          child: const Text('Delete'),
        ),
      ],
    ),
  );
}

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
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 16,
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
      ),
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
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade400, Colors.blue.shade600],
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
                  Row(
                    children: [
                      Text(
                        'Code: ${product['itemCode'] ?? ''}',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: themeProvider.themeTextColor.withOpacity(0.6),
                        ),
                      ),
                      const SizedBox(width: 8),

                      _buildInfoChip(
                        'Qty: ${product['quantity']}',
                        LucideIcons.package,
                        themeProvider,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildInfoChipWithIcon(
                        '${product['price']}',
                        LucideIcons.tag,
                        themeProvider,
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // const Icon(LucideIcons.receipt, size: 14, color: Colors.green),
                            // const SizedBox(width: 4),
                            Text(
                              'Total: ',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            Icon(
                              LucideIcons.saudiRiyal600,
                              color: Colors.green,
                              size: 14,
                            ),
                            Text(
                              '${product['lineGrand']}',
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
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
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(
    String label,
    IconData icon,
    ThemeProvider themeProvider,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: themeProvider.themeTextColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon(icon, size: 12, color: themeProvider.themeTextColor.withOpacity(0.6)),
          // const SizedBox(width: 4),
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

  Widget _buildInfoChipWithIcon(
    String label,
    IconData icon,
    ThemeProvider themeProvider,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: themeProvider.themeTextColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon(icon, size: 12, color: themeProvider.themeTextColor.withOpacity(0.6)),
          // const SizedBox(width: 4),
          Text(
            'Price: ',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: themeProvider.themeTextColor.withOpacity(0.7),
            ),
          ),
          Icon(
            LucideIcons.saudiRiyal500,
            size: 13,
            color: themeProvider.themeTextColor.withOpacity(0.7),
          ),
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

  const _SummaryRow({
    required this.label,
    required this.value,
    required this.themeProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: themeProvider.themeTextColor.withOpacity(0.7),
            ),
          ),
          Row(
            children: [
              Icon(
                LucideIcons.saudiRiyal500,
                color: themeProvider.themeTextColor,
                size: 15,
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
          ),
        ],
      ),
    );
  }
}
