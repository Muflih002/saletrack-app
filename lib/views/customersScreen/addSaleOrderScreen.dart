import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/customerController/saleOrderProvider.dart';
import 'package:saletrack/controllers/customerController/customerProvider.dart';
import 'package:saletrack/models/customersModels/customerModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';

class AddSaleOrderScreen extends StatelessWidget {
  const AddSaleOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderCtrl = Provider.of<AddSaleOrderProvider>(context);
    final customerCtrl = Provider.of<CustomerProvider>(context);
    final productCtrl = Provider.of<ProductProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      // appBar: AppBar(
      //   title: const Text('Create Purchase Order'),
      //   actions: [
      //     IconButton(
      //       icon: const Icon(Icons.save),
      //       onPressed: orderCtrl.isLoading
      //           ? null
      //           : () => orderCtrl.saveOrder(context),
      //     ),
      //   ],
      // ),
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [
              GlassContainer(
                margin: EdgeInsets.symmetric(horizontal: 16),padding: EdgeInsets.all(6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: GlassContainer(padding: EdgeInsets.all(10),
                        child: Icon(
                          Icons.keyboard_arrow_left,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                    ),
                    Text(
                      "Create Sale Order",
                      style: TextStyle(
                        color: themeProvider.themeTextColor,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(width: 40),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---------- CUSTOMER SECTION ----------
                      Padding(
                        padding: const EdgeInsets.only(left:8.0),
                        child: Text(
                          'Customer',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () async {
                          final customer = await Navigator.push<Customer>(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => CustomerSearchScreen(
                                customers: customerCtrl.customers,
                              ),
                            ),
                          );
                          if (customer != null) orderCtrl.setCustomer(customer);
                        },
                        child: GlassContainer(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          borderRadius: 15,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 16,
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.business, color: Colors.grey),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    orderCtrl.selectedCustomer?.name ??
                                        'Select customer...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: orderCtrl.selectedCustomer == null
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
                      ),
                      const SizedBox(height: 8),

                      // ---------- PRODUCT SECTION ----------
                      Padding(
                        padding: const EdgeInsets.only(left:  8.0),
                        child: Text(
                          'Add Product',
                          style: TextStyle(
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
                              style: TextStyle(
                                color: themeProvider.themeTextColor,
                              ),
                            );
                          }
                          return InkWell(
                            onTap: () async {
                              final prod = await Navigator.push<Product>(
                                context,
                                CupertinoPageRoute(
                                  builder: (context) => ProductSearchScreen(
                                    products: prodCtrl.products,
                                  ),
                                ),
                              );
                              if (prod != null) orderCtrl.selectProduct(prod);
                            },
                            child: GlassContainer(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              borderRadius: 15,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 16,
                                ),
                                // decoration: BoxDecoration(
                                //   border: Border.all(color: Colors.grey.shade400),
                                //   borderRadius: BorderRadius.circular(12),
                                // ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.inventory,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        orderCtrl.productNameCtrl.text.isEmpty
                                            ? 'Select product...'
                                            : orderCtrl.productNameCtrl.text,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color:
                                              orderCtrl
                                                  .productNameCtrl
                                                  .text
                                                  .isEmpty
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

                      // Item code (read-only)
                      Row(
                        children: [
                          Expanded(
                            child: GlassContainer(
                              padding: EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(
                                  color: themeProvider.themeTextColor,
                                ),
                                cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.itemCodeCtrl,
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Item Code',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(12),
                                    ),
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
                          SizedBox(width: 12),
                          Expanded(
                            child: GlassContainer(
                              padding: EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(
                                  color: themeProvider.themeTextColor,
                                ),
                                cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.priceCtrl,
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Price (SAR)',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(12),
                                    ),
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

                      // Price & GST Row
                      // Row(
                      //   children: [

                      //     // const SizedBox(width: 12),
                      //     // Expanded(
                      //     //   child: TextFormField(
                      //     //     controller: orderCtrl.gstRateCtrl,
                      //     //     readOnly: true,
                      //     //     decoration: const InputDecoration(
                      //     //       labelText: 'GST %',
                      //     //       border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                      //     //       prefixIcon: Icon(Icons.percent),
                      //     //     ),
                      //     //   ),
                      //     // ),
                      //   ],
                      // ),
                      // const SizedBox(height: 12),

                      // Quantity & Total
                      Row(
                        children: [
                          Expanded(
                            child: GlassContainer(
                              padding: EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(
                                  color: themeProvider.themeTextColor,
                                ),
                                cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.quantityCtrl,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Quantity',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(12),
                                    ),
                                    borderSide: BorderSide.none,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.numbers,
                                    color: themeProvider.themeTextColor,
                                  ),
                                ),
                                onChanged: (_) {
                                  orderCtrl.calculateTotals();
                                  orderCtrl.checkStock(context);
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GlassContainer(
                              padding: EdgeInsets.all(0),
                              borderRadius: 15,
                              child: TextFormField(
                                style: TextStyle(
                                  color: themeProvider.themeTextColor,
                                ),
                                controller: orderCtrl.totalPriceCtrl,
                                readOnly: true,
                                decoration: InputDecoration(
                                  hintText: 'Total (SAR)',
                                  hintStyle: TextStyle(
                                    color: themeProvider.themeTextColor,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(12),
                                    ),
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
                              SizedBox(width: 5),
                              Text(
                                'Add Product',
                                style: TextStyle(
                                  color: themeProvider.themeTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // SizedBox(
                      //   width: double.infinity,
                      //   child: ElevatedButton.icon(style: ButtonStyle(backgroundColor: ),
                      //     icon:  Icon(Icons.add_shopping_cart,color: themeProvider.themeTextColor,),
                      //     label:  Text('Add Product',style: TextStyle(color: themeProvider.themeTextColor),),
                      //     onPressed: () => orderCtrl.addProduct(context),
                      //   ),
                      // ),
                      const SizedBox(height: 16),

                      // ---------- ADDED PRODUCTS ----------
                      if (orderCtrl.products.isNotEmpty) ...[
                        Text(
                          'Products in Order',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: orderCtrl.products.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (ctx, i) {
                            final p = orderCtrl.products[i];
                            return GlassContainer(
                              padding: EdgeInsets.all(0),
                              borderRadius: 15,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                decoration: BoxDecoration(
                                  // color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  //     boxShadow: [
                                  // BoxShadow(
                                  //   color: Colors.grey.withOpacity(0.2),
                                  //   spreadRadius: 1,
                                  //   blurRadius: 3,
                                  //   offset: const Offset(0, 1),
                                  // ),
                                  //     ],
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(
                                    children: [
                                      // Leading CircleAvatar
                                      GlassContainer(
                                        child: Text(
                                          '${i + 1}',
                                          style: TextStyle(
                                            color: themeProvider.themeTextColor,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),

                                      // Title and Subtitle
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              p['productName'] ?? '',
                                              style: TextStyle(
                                                color: themeProvider
                                                    .themeTextColor,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Qty: ${p['quantity']}  •  Price: ${p['price']} SAR   \nTotal: ${p['lineGrand']} SAR',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: themeProvider
                                                    .themeTextColor
                                                    .withOpacity(0.7),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Trailing IconButton
                                      IconButton(
                                        icon: const Icon(
                                          Icons.delete_outline_outlined,
                                          color: Colors.red,
                                        ),
                                        onPressed: () =>
                                            orderCtrl.removeProduct(i),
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
                          padding: EdgeInsets.all(0),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                _totalRow(
                                  context,
                                  'Subtotal',
                                  orderCtrl.totalAmount,
                                ),
                                _totalRow(context, 'GST', orderCtrl.totalGst),
                                const Divider(),
                                _totalRow(
                                  context,
                                  'Grand Total',
                                  orderCtrl.grandTotal,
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
              InkWell(
                onTap: () => orderCtrl.saveOrder(context),
                child: GlassContainer(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Text(
                      'Save Order',
                      style: TextStyle(
                        color: themeProvider.themeTextColor,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _totalRow(
    BuildContext context,
    String label,
    double amount, {
    bool isBold = false,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: themeProvider.themeTextColor,
          ),
        ),
        Text(
          'SAR ${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: themeProvider.themeTextColor,
          ),
        ),
      ],
    );
  }
}

class CustomerSearchScreen extends StatefulWidget {
  final List<Customer> customers;
  const CustomerSearchScreen({Key? key, required this.customers}) : super(key: key);

  @override
  State<CustomerSearchScreen> createState() => _CustomerSearchScreenState();
}

class _CustomerSearchScreenState extends State<CustomerSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Customer> _filteredCustomers = [];

  @override
  void initState() {
    super.initState();
    _filteredCustomers = widget.customers;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterCustomers(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredCustomers = widget.customers;
      } else {
        final q = query.toLowerCase();
        _filteredCustomers = widget.customers.where((v) {
          return v.name.toLowerCase().contains(q) ||
              v.phone.contains(q) ||
              (v.gstNo?.contains(q) ?? false);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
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
                      'Select Customer',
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

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: GlassContainer(
                  borderRadius: 12,
                  padding: const EdgeInsets.all(0),
                  child: TextField(
                    controller: _searchController,
                    autofocus: true,
                    cursorColor: themeProvider.themeTextColor,
                    style: GoogleFonts.poppins(
                      color: themeProvider.themeTextColor,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search by name, phone, or GST...',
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
                                _filterCustomers('');
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: _filterCustomers,
                  ),
                ),
              ),

              // Results Count
              if (_searchController.text.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '${_filteredCustomers.length} customer${_filteredCustomers.length != 1 ? 's' : ''} found',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: themeProvider.themeTextColor.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 8),

              // Vendors List
              Expanded(
                child: _filteredCustomers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.searchX,
                              size: 64,
                              color: themeProvider.themeTextColor.withOpacity(
                                0.3,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No customers found',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: themeProvider.themeTextColor.withOpacity(
                                  0.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _filteredCustomers.length,
                        itemBuilder: (context, index) {
                          final customer = _filteredCustomers[index];
                          return GestureDetector(
                            onTap: () => Navigator.pop(context, customer),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: GlassContainer(
                                borderRadius: 12,
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.blue.shade400,
                                            Colors.blue.shade600,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        customer.name[0].toUpperCase(),
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            customer.name,
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  themeProvider.themeTextColor,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                LucideIcons.phone,
                                                size: 12,
                                                color: themeProvider
                                                    .themeTextColor
                                                    .withOpacity(0.6),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                customer.phone,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 13,
                                                  color: themeProvider
                                                      .themeTextColor
                                                      .withOpacity(0.7),
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (customer.gstNo != null &&
                                              customer.gstNo!.isNotEmpty) ...[
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Icon(
                                                  LucideIcons.fileText,
                                                  size: 12,
                                                  color: themeProvider
                                                      .themeTextColor
                                                      .withOpacity(0.6),
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  customer.gstNo!,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 12,
                                                    color: themeProvider
                                                        .themeTextColor
                                                        .withOpacity(0.6),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: themeProvider.themeTextColor
                                          .withOpacity(0.4),
                                    ),
                                  ],
                                ),
                              ),
                            ),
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

class ProductSearchScreen extends StatefulWidget {
  final List<Product> products;
  const ProductSearchScreen({Key? key, required this.products})
    : super(key: key);

  @override
  State<ProductSearchScreen> createState() => _ProductSearchScreenState();
}

class _ProductSearchScreenState extends State<ProductSearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _filteredProducts = [];

  @override
  void initState() {
    super.initState();
    _filteredProducts = widget.products;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredProducts = widget.products;
      } else {
        final searchLower = query.toLowerCase();
        _filteredProducts = widget.products.where((product) {
          return product.name.toLowerCase().contains(searchLower) ||
              product.itemCode.toLowerCase().contains(searchLower) ||
              product.nameInArabic.toLowerCase().contains(searchLower);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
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
                      'Select Product',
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

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: GlassContainer(
                  borderRadius: 12,
                  padding: const EdgeInsets.all(0),
                  child: TextField(
                    controller: _searchController,
                    autofocus: true,
                    cursorColor: themeProvider.themeTextColor,
                    style: GoogleFonts.poppins(
                      color: themeProvider.themeTextColor,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Search by name, code, or arabic name...',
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
                                _filterProducts('');
                              },
                            )
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: _filterProducts,
                  ),
                ),
              ),

              // Results Count
              if (_searchController.text.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '${_filteredProducts.length} product${_filteredProducts.length != 1 ? 's' : ''} found',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: themeProvider.themeTextColor.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 8),

              // Products List
              Expanded(
                child: _filteredProducts.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              LucideIcons.searchX,
                              size: 64,
                              color: themeProvider.themeTextColor.withOpacity(
                                0.3,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No products found',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                color: themeProvider.themeTextColor.withOpacity(
                                  0.6,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: _filteredProducts.length,
                        itemBuilder: (context, index) {
                          final product = _filteredProducts[index];
                          return GestureDetector(
                            onTap: () => Navigator.pop(context, product),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: GlassContainer(
                                borderRadius: 12,
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.green.shade400,
                                            Colors.green.shade600,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        product.name.isNotEmpty
                                            ? product.name[0].toUpperCase()
                                            : '?',
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name,
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color:
                                                  themeProvider.themeTextColor,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                LucideIcons.hash,
                                                size: 12,
                                                color: themeProvider
                                                    .themeTextColor
                                                    .withOpacity(0.6),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                product.itemCode,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 13,
                                                  color: themeProvider
                                                      .themeTextColor
                                                      .withOpacity(0.7),
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                          if (product
                                              .nameInArabic
                                              .isNotEmpty) ...[
                                            const SizedBox(height: 4),
                                            Text(
                                              product.nameInArabic,
                                              style: GoogleFonts.poppins(
                                                fontSize: 12,
                                                color: themeProvider
                                                    .themeTextColor
                                                    .withOpacity(0.6),
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.green.withOpacity(
                                              0.2,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Text(
                                            '${(product.totalAmount ?? 0).toStringAsFixed(2)} SAR',
                                            style: GoogleFonts.poppins(
                                              color: Colors.green.shade700,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.green.shade400,
                                                Colors.green.shade600,
                                              ],
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                LucideIcons.plus,
                                                size: 14,
                                                color: Colors.white,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                'Add',
                                                style: GoogleFonts.poppins(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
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
                            ),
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
