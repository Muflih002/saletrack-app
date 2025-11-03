// screens/vendors_list_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/vendorProvider.dart';
import 'package:saletrack/models/vendorModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/vendorScreen/addPurchaseOrderScreen.dart';
import 'package:saletrack/views/vendorScreen/addVendorScreen.dart';
import 'package:saletrack/views/vendorScreen/listPurchaseOrdersScreen.dart';
import 'package:saletrack/views/vendorScreen/purchasesListScreen.dart';
import 'package:saletrack/views/vendorScreen/vendorDetailsScreen.dart';

class VendorsListScreen extends StatelessWidget {
  static const routeName = '/vendors-list';
  const VendorsListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vendorProvider=Provider.of<VendorProvider>(context);
    final themeProvider=Provider.of<ThemeProvider>(context);
    return Scaffold(backgroundColor: Colors.transparent,
      // appBar: AppBar(backgroundColor: Colors.transparent,
      //   // title: const Text('Vendors'),
      //   // centerTitle: true,
      //   // actions: [
      //   //   IconButton(
      //   //     icon: const Icon(Icons.add),
      //   //     onPressed: () => Navigator.pushNamed(context, AddVendorScreen.routeName),
      //   //   ),
      //   // ],
      // ),
      body: Container(decoration:BoxDecoration(color: Colors.transparent, gradient:themeProvider.themeGradientBGColor ) ,
        child: Column(
          children: [
            VendorSelectionWidget(),
          vendorProvider.isVendor?  Expanded(
              child: Column(
                children: [
                  _SearchBar(),
                  const Expanded(child: _VendorsList()),
                ],
              ),
            ):
            Expanded(child: PurchaseOrderListScreen()),
             Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(onTap: (){ Navigator.push(context,MaterialPageRoute(builder: (context) => AddVendorScreen(),));},
                        child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(16),child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                          //Icon(LucideIcons.plus,color: themeProvider.themeTextColor),SizedBox(width: 10,),
                            Text('Add Vendor',style: GoogleFonts.poppins(color: themeProvider.themeTextColor,),),
                          ],
                        ),),),
                      ),
                    ),
                     Expanded(
                      child: GestureDetector(onTap: (){ Navigator.push(context,MaterialPageRoute(builder: (context) => AddPurchaseOrderScreen(),));},
                        child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(16),child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                          //Icon(LucideIcons.plus,color: themeProvider.themeTextColor),SizedBox(width: 10,),
                            Text('Add Order',style: GoogleFonts.poppins(color: themeProvider.themeTextColor,),),
                          ],
                        ),),),
                      ),
                    ), Expanded(
                      child: GestureDetector(onTap: (){ Navigator.push(context,MaterialPageRoute(builder: (context) => PurchasesListScreen(),));},
                        child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(16),child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                          //Icon(LucideIcons.plus,color: themeProvider.themeTextColor),SizedBox(width: 10,),
                            Text('Purchases',style: GoogleFonts.poppins(color: themeProvider.themeTextColor,),),
                          ],
                        ),),),
                      ),
                    ),
                  ],
                ),
              )
          ],
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => Navigator.push(context,MaterialPageRoute(builder: (context) => AddVendorScreen(),)),
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}

// Search Bar
class _SearchBar extends StatefulWidget {
  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(0),
        child: TextField(cursorColor: themeProvider.themeTextColor, style: TextStyle(color: themeProvider.themeTextColor),
          controller: _controller,
          decoration: InputDecoration(
            hintText: 'Search vendors...',
            hintStyle: GoogleFonts.poppins(color: themeProvider.themeTextColor),
            prefixIcon:  Icon(LucideIcons.search,color: themeProvider.themeTextColor,),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      context.read<VendorProvider>().search('');
                    },
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),borderSide: BorderSide.none),
          ),
          onChanged: (value) => context.read<VendorProvider>().search(value),
        ),
      ),
    );
  }
}

// Vendors List
class _VendorsList extends StatelessWidget {
  const _VendorsList();

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return Consumer<VendorProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.isEmpty) {
          return Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      Text(
                        'No vendors found',
                        style: GoogleFonts.poppins(fontSize: 18, color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () => provider.refresh(),
                        icon:  Icon(Icons.refresh,color: themeProvider.themeTextColor.withOpacity(0.8)),
                        label:  Text('Refresh',style: GoogleFonts.poppins(color:  themeProvider.themeTextColor.withOpacity(0.8)),),
                      ),
                    ],
                  ),
                ),
              ),
           ],
          );
        }

        return RefreshIndicator(
          onRefresh: provider.refresh,
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: provider.vendors.length,
                  itemBuilder: (context, index) {
                    final vendor = provider.vendors[index];
                    return _VendorTile(vendor: vendor);
                  },
                ),
              ),
             
            ],
          ),

        );
      },
    );
  }
}

// Vendor Tile
class _VendorTile extends StatelessWidget {
  final Vendor vendor;
  const _VendorTile({required this.vendor});

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return GestureDetector(onTap: () {
          // Navigate to detail/edit
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => VendorDetailScreen(vendor: vendor),
            ),
          );
        },
      child: GlassContainer(borderRadius: 12,padding: EdgeInsets.all(16),margin: EdgeInsets.only(bottom: 8),
       child: Row(children: [GlassContainer(
         child: Center(
           child: Text(
             vendor.name.substring(0, 1).toUpperCase(),
             style:  GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 22,color: themeProvider.themeTextColor),
           ),
         ),
       ),
      SizedBox(width: 10,),
       Expanded(
         child: Column(crossAxisAlignment: CrossAxisAlignment.start,  children: [ Text(
              vendor.name,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: themeProvider.themeTextColor),
            ),
            
                const SizedBox(height: 4),
         
             Row(
          children: [Text('Ph: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
            Text(vendor.phone, style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
          ],
             ),
             Row(
          children: [
            Text('Address: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
            Text('${vendor.city}, ${vendor.district}', 
                 style: GoogleFonts.poppins(fontSize: 12, color: themeProvider.themeTextColor.withOpacity(0.7))),
          ],
             ),
           //   Row(children: [ Text('Vat No: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))), if (vendor.gstNo != null)
           //     Text(vendor.gstNo!, style: GoogleFonts.poppins(fontSize: 12, color: themeProvider.themeTextColor.withOpacity(0.7))),
           // ],)
            
            ],),
       ),
      
      Icon(Icons.arrow_forward_ios, size: 16,color: themeProvider.themeTextColor.withOpacity(0.7)),
          
       ],)
       
       
       
      //      ListTile(
      //         contentPadding: const EdgeInsets.symmetric(horizontal:  16,vertical: 6),
      //         leading: 
      //         title: Text(
      //           vendor.name,
      //           style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: themeProvider.themeTextColor),
      //         ),
      //        // Update subtitle in _VendorTile:
      // subtitle: Column(
      //   crossAxisAlignment: CrossAxisAlignment.start,
      //   children: [
      //     const SizedBox(height: 4),
      
      //     Row(
      //       children: [Text('Ph: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
      //         Text(vendor.phone, style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
      //       ],
      //     ),
      //     Row(
      //       children: [
      //         Text('Address: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
      //         Text('${vendor.city}, ${vendor.district}', 
      //              style: GoogleFonts.poppins(fontSize: 12, color: themeProvider.themeTextColor.withOpacity(0.7))),
      //       ],
      //     ),
      //   //   Row(children: [ Text('Vat No: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))), if (vendor.gstNo != null)
      //   //     Text(vendor.gstNo!, style: GoogleFonts.poppins(fontSize: 12, color: themeProvider.themeTextColor.withOpacity(0.7))),
      //   // ],)
      //    ],
      // ),
      //         trailing:  Icon(Icons.arrow_forward_ios, size: 16,color: themeProvider.themeTextColor.withOpacity(0.7)),
      //         onTap: () {
      //           // Navigate to detail/edit
      //           Navigator.push(
      //             context,
      //             MaterialPageRoute(
      //               builder: (_) => VendorDetailScreen(vendor: vendor),
      //             ),
      //           );
      //         },
      //       ),
         
      ),
    );
  }
}
class VendorSelectionWidget extends StatelessWidget {
  
  final double? fontSize;

  const VendorSelectionWidget({
    Key? key,

    this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    final languageProvider=Provider.of<LanguageProvider>(context);
    final vendorProvider = Provider.of<VendorProvider>(context);

  
    final double textSize = fontSize ?? 14;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GlassContainer(padding: EdgeInsets.symmetric(horizontal: 6,vertical: 6),
        child: Row(
          children: [
            // SALES
            Expanded(
              child: GestureDetector(
                onTap: () => vendorProvider.selectVendor(),
                child:vendorProvider.isVendor? GlassContainer(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  child: Center(
                    child: Text(
                      'Vendors',
                      style: GoogleFonts.poppins(
                        fontSize: textSize,
                        fontWeight: FontWeight.w500,
                        color: vendorProvider.isVendor ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
                  ),
                ):Center(
                  child: Text(
                        'Vendors',
                        style: GoogleFonts.poppins(
                          fontSize: textSize,
                          fontWeight: FontWeight.w500,
                          color: vendorProvider.isVendor ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                        ),
                      ),
                ),
              ),
            ),
              
            // SALES RETURN
            Expanded(
              child: GestureDetector(
                onTap: () => vendorProvider.selectPurchaseOrders(),
                child:vendorProvider.isPurchaseOrder? GlassContainer(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                  child: Center(
                    child: Text(
                      'Purchase Orders',
                      style: GoogleFonts.poppins(
                        fontSize: textSize,
                        fontWeight: FontWeight.w500,
                        color: vendorProvider.isPurchaseOrder ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
                  ),
                ):Center(
                  child: Text(
                      'Purchase Orders',
                      style: GoogleFonts.poppins(
                        fontSize: textSize,
                        fontWeight: FontWeight.w500,
                        color: vendorProvider.isPurchaseOrder ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}