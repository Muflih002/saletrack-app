import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/editPurchaseOrderProvider.dart';
import 'package:saletrack/models/purchaseModels/orderModel.dart';
import 'package:saletrack/models/purchaseModels/vendorModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';

class EditPurchaseOrderScreen extends StatefulWidget {
  final OrderModel order;
  const EditPurchaseOrderScreen({Key? key, required this.order}) : super(key: key);

  @override
  State<EditPurchaseOrderScreen> createState() => _EditPurchaseOrderScreenState();
}

class _EditPurchaseOrderScreenState extends State<EditPurchaseOrderScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<EditPurchaseOrderProvider>(context, listen: false);
      provider.loadOrder(widget.order);
    });
  }

  @override
  Widget build(BuildContext context) {
    final orderCtrl = Provider.of<EditPurchaseOrderProvider>(context);
    final productCtrl = Provider.of<ProductProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              GlassContainer(padding: EdgeInsets.all(6),
                margin: const EdgeInsets.symmetric(horizontal: 16),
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
                      "Edit Purchase Order",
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

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Vendor Info (Read-only)
                      Padding(
                        padding: const EdgeInsets.only(left: 8.0),
                        child: Text(
                          'Vendor',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      GlassContainer(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        borderRadius: 15,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                          child: Row(
                            children: [
                              const Icon(Icons.business, color: Colors.grey),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      orderCtrl.vendorName,
                                      style: GoogleFonts.poppins(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: themeProvider.themeTextColor,
                                      ),
                                    ),
                                    Text(
                                      orderCtrl.vendorPhone,
                                      style: GoogleFonts.poppins(
                                        fontSize: 13,
                                        color: themeProvider.themeTextColor.withOpacity(0.6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.lock,
                                color: themeProvider.themeTextColor.withOpacity(0.4),
                                size: 18,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Add Product Section
                      Padding(
                        padding: const EdgeInsets.only(left:  8.0),
                        child: Text(
                          'Add Product',
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Product selector
                      Consumer<ProductProvider>(
                        builder: (_, prodCtrl, __) {
                          if (prodCtrl.products.isEmpty) {
                            return Text(
                              'No products. Add them first.',
                              style: GoogleFonts.poppins(
                                color: themeProvider.themeTextColor,
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () async {
                              final prod = await showSearch(
                                context: context,
                                delegate: ProductSearchDelegate(
                                  products: prodCtrl.products,
                                ),
                              );
                              if (prod != null) orderCtrl.selectProduct(prod);
                            },
                            child: GlassContainer(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              borderRadius: 15,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.inventory, color: Colors.grey),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        orderCtrl.productNameCtrl.text.isEmpty
                                            ? 'Select product...'
                                            : orderCtrl.productNameCtrl.text,
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          color: orderCtrl.productNameCtrl.text.isEmpty
                                              ? themeProvider.themeTextColor
                                                  .withOpacity(0.6)
                                              : themeProvider.themeTextColor,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      Icons.search,
                                      color: themeProvider.themeTextColor,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),

                      // Item code & Price
                      Row(
                        children: [
                          Expanded(
                            child: GlassContainer(
                              padding: const EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(color: themeProvider.themeTextColor),
                                cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.itemCodeCtrl,
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Item Code',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12)),
                                    borderSide: BorderSide.none,
                                  ),
                                  prefixIcon: Icon(
                                    LucideIcons.code,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GlassContainer(
                              padding: const EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(color: themeProvider.themeTextColor),
                                cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.priceCtrl,
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Price (SAR)',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12)),
                                    borderSide: BorderSide.none,
                                  ),
                                  prefixIcon: Icon(
                                    LucideIcons.saudiRiyal,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // Quantity & Total
                      Row(
                        children: [
                          Expanded(
                            child: GlassContainer(
                              padding: const EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(color: themeProvider.themeTextColor),
                                cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.quantityCtrl,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Quantity',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12)),
                                    borderSide: BorderSide.none,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.numbers,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                                onChanged: (_) {
                                  orderCtrl.calculateTotals();
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GlassContainer(
                              padding: const EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(color: themeProvider.themeTextColor),
                                controller: orderCtrl.totalPriceCtrl,
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Total (SAR)',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: const OutlineInputBorder(
                                    borderRadius: BorderRadius.all(Radius.circular(12)),
                                    borderSide: BorderSide.none,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.calculate,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Add button
                      InkWell(
                        onTap: () => orderCtrl.addProduct(context),
                        child: GlassContainer(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add_shopping_cart,
                                color: themeProvider.themeTextColor,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                'Add Product',
                                style: GoogleFonts.poppins(
                                  color: themeProvider.themeTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Products List
                      if (orderCtrl.products.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.only(left:  8.0),
                          child: Text(
                            'Products in Order',
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: themeProvider.themeTextColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: orderCtrl.products.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (ctx, i) {
                            final p = orderCtrl.products[i];
                            return GlassContainer(
                              padding: const EdgeInsets.all(0),
                              borderRadius: 15,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      GlassContainer(
                                        child: Text(
                                          '${i + 1}',
                                          style: GoogleFonts.poppins(
                                            color: themeProvider.themeTextColor,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              p['productName'] ?? '',
                                              style: GoogleFonts.poppins(
                                                color: themeProvider.themeTextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Qty: ${p['quantity']}  •  Price: ${p['price']} SAR\nTotal: ${p['lineGrand']} SAR',
                                              style: GoogleFonts.poppins(
                                                fontSize: 14,
                                                color: themeProvider.themeTextColor
                                                    .withOpacity(0.7),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.delete_outline_outlined,
                                          color: Colors.red,
                                        ),
                                        onPressed: () => orderCtrl.removeProduct(i),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        // Totals
                        GlassContainer(
                          borderRadius: 15,
                          padding: const EdgeInsets.all(0),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                _totalRow(
                                  context,
                                  'Subtotal',
                                  orderCtrl.totalAmount,
                                  themeProvider,
                                ),
                                _totalRow(
                                  context,
                                  'GST',
                                  orderCtrl.totalGst,
                                  themeProvider,
                                ),
                                const Divider(),
                                _totalRow(
                                  context,
                                  'Grand Total',
                                  orderCtrl.grandTotal,
                                  themeProvider,
                                  isBold: true,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Save Button
              GestureDetector(
                onTap: orderCtrl.isLoading
                    ? null
                    : () async {
                        final success = await orderCtrl.updateOrder(context);
                        if (success) {
                          Navigator.pop(context);
                        }
                      },
                child: GlassContainer(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: orderCtrl.isLoading
                        ? const CircularProgressIndicator()
                        : Text(
                            'Update Order',
                            style: GoogleFonts.poppins(
                              color: themeProvider.themeTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ),
              SizedBox(height: 16,)
            ],
          ),
        ),
      ),
    );
  }

  Widget _totalRow(
    BuildContext context,
    String label,
    double amount,
    ThemeProvider themeProvider, {
    bool isBold = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: themeProvider.themeTextColor,
          ),
        ),
        Text(
          'SAR ${amount.toStringAsFixed(2)}',
          style: GoogleFonts.poppins(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: themeProvider.themeTextColor,
          ),
        ),
      ],
    );
  }
}

// Product Search Delegate (same as AddPurchaseOrderScreen)
class ProductSearchDelegate extends SearchDelegate<Product?> {
  final List<Product> products;

  ProductSearchDelegate({required this.products});

  @override
  String get searchFieldLabel => 'Search products...';

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _buildSearchResults();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _buildSearchResults();
  }

  Widget _buildSearchResults() {
    final filteredProducts = products.where((product) {
      final searchLower = query.toLowerCase();
      return product.name.toLowerCase().contains(searchLower) ||
          product.itemCode.toLowerCase().contains(searchLower) ||
          product.nameInArabic.toLowerCase().contains(searchLower);
    }).toList();

    if (filteredProducts.isEmpty) {
      return Container(
        color: Colors.grey[50],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text(
                'No products found',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      color: Colors.grey[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(height: 10),
          itemCount: filteredProducts.length,
          itemBuilder: (context, index) {
            final product = filteredProducts[index];
            return InkWell(
              onTap: () => close(context, product),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.blue.shade50,
                      child: Text(
                        product.name.isNotEmpty
                            ? product.name[0].toUpperCase()
                            : '?',
                        style: TextStyle(
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Code: ${product.itemCode}',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '₹${(product.totalAmount ?? 0).toStringAsFixed(2)}',
                          style: TextStyle(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Add',
                            style: TextStyle(
                              color: Colors.green.shade700,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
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
        ),
      ),
    );
  }
}