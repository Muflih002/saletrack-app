import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/models/purchaseModels/orderModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/vendorScreen/purchaseOrderDetailScreen.dart';

class PurchaseOrderListScreen extends StatefulWidget {
  static const routeName = '/orders-list';
  const PurchaseOrderListScreen({Key? key}) : super(key: key);

  @override
  State<PurchaseOrderListScreen> createState() => _PurchaseOrderListScreenState();
}

class _PurchaseOrderListScreenState extends State<PurchaseOrderListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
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
              //         'Purchase Orders',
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

              // Orders List
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('ORDERS')
                      .orderBy('orderDate', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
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
                              'No orders found',
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                color: themeProvider.themeTextColor.withOpacity(0.6),
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    // Filter orders based on search
                    final orders = snapshot.data!.docs
                        .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
                        .where((order) {
                          if (_searchQuery.isEmpty) return true;
                          return order.vendorName.toLowerCase().contains(_searchQuery) ||
                                 order.invoiceNumber.toLowerCase().contains(_searchQuery);
                        })
                        .toList();

                    if (orders.isEmpty) {
                      return Center(
                        child: Text(
                          'No matching orders',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: themeProvider.themeTextColor.withOpacity(0.6),
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        final order = orders[index];
                        return _OrderTile(order: order);
                      },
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

class _OrderTile extends StatelessWidget {
  final OrderModel order;
  const _OrderTile({required this.order});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) => OrderDetailScreen(order: order),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
        ),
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
                          order.vendorName,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          order.invoiceNumber,
                          style: GoogleFonts.poppins(
                            fontSize: 13,fontWeight: FontWeight.w600,
                            color: themeProvider.themeTextColor.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.green.withOpacity(0.4),
                      ),
                    ),
                    child: Row(
                      children: [Icon(LucideIcons.saudiRiyal600,color: Colors.green,size: 15,),
                        Text(
                          ' ${order.grandTotal.toStringAsFixed(2)}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        LucideIcons.calendar500,
                        size: 14,
                        color: themeProvider.themeTextColor.withOpacity(0.6),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate),
                        style: GoogleFonts.poppins(
                          fontSize: 13,fontWeight: FontWeight.w600,
                          color: themeProvider.themeTextColor.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Row(
                    children: [
                      Icon(
                        LucideIcons.package500,
                        size: 14,
                        color: themeProvider.themeTextColor.withOpacity(0.6),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${order.products.length} items',
                        style: GoogleFonts.poppins(
                          fontSize: 13,fontWeight: FontWeight.w600,
                          color: themeProvider.themeTextColor.withOpacity(0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    LucideIcons.user500,
                    size: 14,
                    color: themeProvider.themeTextColor.withOpacity(0.6),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Added by: ${order.addedByName}',
                          style: GoogleFonts.poppins(
                            fontSize: 13,fontWeight: FontWeight.w600,
                            color: themeProvider.themeTextColor.withOpacity(0.6),
                          ),
                        ),


                        Container(decoration: BoxDecoration( boxShadow: [
                              BoxShadow(
                                color:order.isPurchased==false? Colors.amberAccent.withOpacity(0.15):Colors.green.withOpacity(0.15), // shadow color
                                spreadRadius: 1, // how wide the shadow spreads
                                blurRadius: 10,   // how soft the shadow is
                                offset: Offset(0,0), // horizontal and vertical offset
                              ),
                            ],
                        ),
                          child: order.isPurchased==false? Text(
                            'Pending',
                            style: GoogleFonts.poppins(
                              fontSize: 14,fontWeight: FontWeight.w600,
                              color: Colors.amberAccent[700],
                            ),
                          ):Text(
                            'Purchased',
                            style: GoogleFonts.poppins(
                              fontSize: 14,fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                        )
                      ],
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
}