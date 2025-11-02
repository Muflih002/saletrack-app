import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/purchaseOrderProvider.dart';
import 'package:saletrack/controllers/vendorController/vendorProvider.dart';
import 'package:saletrack/models/vendorModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';


class AddPurchaseOrderScreen extends StatelessWidget {
  const AddPurchaseOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderCtrl = Provider.of<AddPurchaseOrderProvider>(context);
    final vendorCtrl = Provider.of<VendorProvider>(context);
    final productCtrl = Provider.of<ProductProvider>(context);
    final themeProvider=Provider.of<ThemeProvider>(context);

    return Scaffold(backgroundColor: Colors.transparent,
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
      body: Container( decoration: BoxDecoration( gradient: themeProvider.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [GlassContainer(margin: EdgeInsets.symmetric(horizontal:  16), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [InkWell(onTap: (){Navigator.pop(context);}, child: Icon(Icons.keyboard_arrow_left,color: themeProvider.themeTextColor,)),Text("Create Purchase Order",style: TextStyle(color: themeProvider.themeTextColor,fontSize: 18),),SizedBox(width: 20,)],),),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---------- VENDOR SECTION ----------
                       Text('Vendor', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: themeProvider.themeTextColor)),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () async {
                          final vendor = await showSearch(
                            context: context,
                            delegate: VendorSearchDelegate(vendors: vendorCtrl.vendors),
                          );
                          if (vendor != null) orderCtrl.setVendor(vendor);
                        },
                        child: GlassContainer(padding: EdgeInsets.symmetric(horizontal: 16),borderRadius: 15,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                            // decoration: BoxDecoration(
                            //   border: Border.all(color: Colors.grey.shade400),
                            //   borderRadius: BorderRadius.circular(12),
                            // ),
                            child: Row(
                              children: [
                                const Icon(Icons.business, color: Colors.grey),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    orderCtrl.selectedVendor?.name ?? 'Select vendor...',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: orderCtrl.selectedVendor == null
                                          ? themeProvider.themeTextColor.withOpacity(0.6)
                                          : themeProvider.themeTextColor,
                                    ),
                                  ),
                                ),
                                 Icon(Icons.search,color:themeProvider.themeTextColor),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                
                      // ---------- PRODUCT SECTION ----------
                       Text('Add Product', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: themeProvider.themeTextColor)),
                      const SizedBox(height: 8),
                
                      // Product selector
                      Consumer<ProductProvider>(
                        builder: (_, prodCtrl, __) {
                          if (prodCtrl.products.isEmpty) {
                            return  Text('No products. Add them first.',style: TextStyle(color:themeProvider.themeTextColor),);
                          }
                          return InkWell(
                            onTap: () async {
                              final prod = await showSearch(
                                context: context,
                                delegate: ProductSearchDelegate(products: prodCtrl.products),
                              );
                              if (prod != null) orderCtrl.selectProduct(prod);
                            },
                            child: GlassContainer(padding: EdgeInsets.symmetric(horizontal: 16),borderRadius: 15,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                // decoration: BoxDecoration(
                                //   border: Border.all(color: Colors.grey.shade400),
                                //   borderRadius: BorderRadius.circular(12),
                                // ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.inventory, color: Colors.grey),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        orderCtrl.productNameCtrl.text.isEmpty
                                            ? 'Select product...'
                                            : orderCtrl.productNameCtrl.text,
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: orderCtrl.productNameCtrl.text.isEmpty
                                              ? themeProvider.themeTextColor.withOpacity(0.6)
                                              : themeProvider.themeTextColor,
                                        ),
                                      ),
                                    ),
                                     Icon(Icons.search,color: themeProvider.themeTextColor,),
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
                            child: GlassContainer(padding: EdgeInsets.all(0),borderRadius: 15,
                              child: TextFormField(style: TextStyle(color: themeProvider.themeTextColor),cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.itemCodeCtrl,
                                readOnly: true,
                                decoration:  InputDecoration(
                                  hintText: 'Item Code',hintStyle: TextStyle(color: themeProvider.themeTextColor),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12),),borderSide: BorderSide.none),
                                  prefixIcon: Icon(LucideIcons.code,color: themeProvider.themeTextColor,),
                                ),
                              ),
                            ),
                          ),SizedBox(width: 12,),
                          Expanded(
                            child: GlassContainer(padding: EdgeInsets.all(0),borderRadius: 15,
                              child: TextFormField(style:TextStyle(color: themeProvider.themeTextColor),cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.priceCtrl,
                                readOnly: true,
                                decoration:  InputDecoration(
                                  hintText: 'Price (SAR)',
                                  hintStyle: TextStyle(color: themeProvider.themeTextColor),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)),borderSide: BorderSide.none),
                                  prefixIcon: Icon(LucideIcons.saudiRiyal,color: themeProvider.themeTextColor,),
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
                            child: GlassContainer(padding: EdgeInsets.all(0),borderRadius: 15,
                              child: TextFormField(style: TextStyle(color: themeProvider.themeTextColor),cursorColor: themeProvider.themeTextColor,
                                controller: orderCtrl.quantityCtrl,
                                keyboardType: TextInputType.number,
                                decoration:  InputDecoration(
                                  hintText: 'Quantity',
                                  hintStyle: TextStyle(color: themeProvider.themeTextColor),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)),borderSide: BorderSide.none),
                                  prefixIcon: Icon(Icons.numbers,color: themeProvider.themeTextColor,),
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
                            child: GlassContainer(padding: EdgeInsets.all(0),borderRadius: 15,
                              child: TextFormField(style: TextStyle(color: themeProvider.themeTextColor),
                                controller: orderCtrl.totalPriceCtrl,
                                readOnly: true,
                                decoration:  InputDecoration(
                                  hintText: 'Total (SAR)',
                                  hintStyle: TextStyle(color: themeProvider.themeTextColor),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12)),borderSide: BorderSide.none),
                                  prefixIcon: Icon(Icons.calculate,color: themeProvider.themeTextColor,),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                
                      // Add button

InkWell(onTap:() => orderCtrl.addProduct(context), child: GlassContainer(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.add_shopping_cart,color: themeProvider.themeTextColor,),SizedBox(width: 5,), Text('Add Product',style: TextStyle(color: themeProvider.themeTextColor),),],),)),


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
                         Text('Products in Order', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: themeProvider.themeTextColor)),
                        const SizedBox(height: 8),
                        ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: orderCtrl.products.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 8),
                          itemBuilder: (ctx, i) {
                            final p = orderCtrl.products[i];
                            return GlassContainer(padding: EdgeInsets.all(0),borderRadius: 15,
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
                                                  child: Text('${i + 1}',style: TextStyle(color: themeProvider.themeTextColor),),
                                                ),
                                                const SizedBox(width: 12),
                                                
                                                // Title and Subtitle
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        p['productName'] ?? '',
                                                        style:  TextStyle(color: themeProvider.themeTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 4),
                                                      Text(
                                                        'Qty: ${p['quantity']}  •  Price: ${p['price']} SAR   \nTotal: ${p['lineGrand']} SAR',
                                                        style: TextStyle(
                              fontSize: 14,
                              color: themeProvider.themeTextColor.withOpacity(0.7),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                
                                                // Trailing IconButton
                                                IconButton(
                                                  icon: const Icon(Icons.delete_outline_outlined, color: Colors.red),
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
                        GlassContainer(borderRadius: 15,padding: EdgeInsets.all(0),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                _totalRow(context, 'Subtotal', orderCtrl.totalAmount),
                                _totalRow(context, 'GST', orderCtrl.totalGst),
                                const Divider(),
                                _totalRow(context,'Grand Total', orderCtrl.grandTotal, isBold: true),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              InkWell(onTap: () => orderCtrl.saveOrder(context), child: GlassContainer(margin: EdgeInsets.symmetric(horizontal: 16), child: Center(child: Text('Save Order',style: TextStyle(color: themeProvider.themeTextColor,fontSize: 18),),),))
            ],
          ),
        ),
      ),
    );
  }

  Widget _totalRow(BuildContext context, String label, double amount, {bool isBold = false}) {final themeProvider=Provider.of<ThemeProvider>(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal,color: themeProvider.themeTextColor)),
        Text(
          'SAR ${amount.toStringAsFixed(2)}',
          style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal,color: themeProvider.themeTextColor),
        ),
      ],
    );
  }
}

class VendorSearchDelegate extends SearchDelegate<Vendor?> {
  final List<Vendor> vendors;
  VendorSearchDelegate({required this.vendors});

  @override
  List<Widget> buildActions(BuildContext context) => [
        IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
      ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => close(context, null),
      );

  @override
  Widget buildResults(BuildContext context) => _buildList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context);

  Widget _buildList(BuildContext context) {
    final results = vendors.where((v) {
      final q = query.toLowerCase();
      return v.name.toLowerCase().contains(q) ||
          v.phone.contains(q) ||
          (v.gstNo?.contains(q) ?? false);
    }).toList();

    if (results.isEmpty) {
      return const Center(child: Text('No vendors found'));
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (_, i) {
        final v = results[i];
        return ListTile(
          leading: CircleAvatar(child: Text(v.name[0].toUpperCase())),
          title: Text(v.name),
          subtitle: Text('${v.phone} ${v.gstNo ?? ''}'.trim()),
          onTap: () {close(context, v);},
        );
      },
    );
  }
}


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
      return Container(color: Colors.grey[50],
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

    return Container(color: Colors.grey[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.separated(separatorBuilder: (context, index) => SizedBox(height: 10,), 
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
                        product.name.isNotEmpty ? product.name[0].toUpperCase() : '?',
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
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
