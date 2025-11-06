// screens/vendors_list_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/languageProvider/laguageProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/customerController/customerProvider.dart';
import 'package:saletrack/models/customersModels/customerModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/customersScreen/addSaleOrderScreen.dart';
import 'package:saletrack/views/customersScreen/addCustomerScreen.dart';
import 'package:saletrack/views/customersScreen/saleOrdersListScreen.dart';
import 'package:saletrack/views/customersScreen/salesListScreen.dart';
import 'package:saletrack/views/customersScreen/customerDetailsScreen.dart';

class CustomersScreen extends StatelessWidget {
  static const routeName = '/vendors-list';
  const CustomersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final customerProvider=Provider.of<CustomerProvider>(context);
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
            CustomerSelectionWidget(),
          customerProvider.isCustomer?  Expanded(
              child: Column(
                children: [
                  _SearchBar(),
                  const Expanded(child: _CustomersList()),
                ],
              ),
            ):
            Expanded(child: SaleOrderListScreen()),
             Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: SingleChildScrollView(scrollDirection:Axis.horizontal ,
                  child: Row(
                    children: [
                      GestureDetector(onTap: (){ Navigator.push(context,CupertinoPageRoute(builder: (context) => AddCustomerScreen(),));},
                        child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(16),child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                          //Icon(LucideIcons.plus,color: themeProvider.themeTextColor),SizedBox(width: 10,),
                            Text('Create Customer',style: GoogleFonts.poppins(color: themeProvider.themeTextColor,),),
                          ],
                        ),),),
                      ),
                      SizedBox(width: 10,),
                       GestureDetector(onTap: (){ Navigator.push(context,CupertinoPageRoute(builder: (context) => AddSaleOrderScreen(),));},
                         child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(16),child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                           //Icon(LucideIcons.plus,color: themeProvider.themeTextColor),SizedBox(width: 10,),
                             Text('Create Order',style: GoogleFonts.poppins(color: themeProvider.themeTextColor,),),
                           ],
                         ),),),
                       ), 
                      SizedBox(width: 10,),
                       
                       GestureDetector(onTap: (){ Navigator.push(context,CupertinoPageRoute(builder: (context) => SalesListScreen(),));},
                         child: GlassContainer(borderRadius: 30,padding: EdgeInsets.all(16),child: Center(child: Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                           //Icon(LucideIcons.plus,color: themeProvider.themeTextColor),SizedBox(width: 10,),
                             Text('Sales',style: GoogleFonts.poppins(color: themeProvider.themeTextColor,),),
                           ],
                         ),),),
                       ),
                    ],
                  ),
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
      padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 16),
      child: GlassContainer(borderRadius: 15,padding: EdgeInsets.all(0),
        child: TextField(cursorColor: themeProvider.themeTextColor, style: TextStyle(color: themeProvider.themeTextColor),
          controller: _controller,
          decoration: InputDecoration(
            hintText: 'Search customers...',
            hintStyle: GoogleFonts.poppins(color: themeProvider.themeTextColor),
            prefixIcon:  Icon(LucideIcons.search,color: themeProvider.themeTextColor,),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      context.read<CustomerProvider>().search('');
                    },
                  )
                : null,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12),borderSide: BorderSide.none),
          ),
          onChanged: (value) => context.read<CustomerProvider>().search(value),
        ),
      ),
    );
  }
}

// Vendors List
class _CustomersList extends StatelessWidget {
  const _CustomersList();

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return Consumer<CustomerProvider>(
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
                        'No customers found',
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
                  itemCount: provider.customers.length,
                  itemBuilder: (context, index) {
                    final customer = provider.customers[index];
                    return _CustomerTile(customer: customer);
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
class _CustomerTile extends StatelessWidget {
  final Customer customer;
  const _CustomerTile({required this.customer});

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    return GestureDetector(onTap: () {
          // Navigate to detail/edit
          Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (_) => CustomerDetailScreen(customer: customer),
            ),
          );
        },
      child: GlassContainer(borderRadius: 12,padding: EdgeInsets.all(16),margin: EdgeInsets.only(bottom: 8),
       child: Row(children: [GlassContainer(padding: EdgeInsets.symmetric(horizontal: 12,vertical: 16),borderRadius: 12,
         child: Center(
           child: Text(
             customer.name.substring(0, 1).toUpperCase(),
             style:  GoogleFonts.poppins(fontWeight: FontWeight.w600,fontSize: 22,color: themeProvider.themeTextColor),
           ),
         ),
       ),
      SizedBox(width: 10,),
       Expanded(
         child: Column(crossAxisAlignment: CrossAxisAlignment.start,  children: [ Text(
              customer.name,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold,color: themeProvider.themeTextColor),
            ),
            
                const SizedBox(height: 4),
         
             Row(
          children: [Text('Ph: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
            Text(customer.phone, style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
          ],
             ),
             Row(
          children: [
            Text('Address: ', style: GoogleFonts.poppins(fontSize: 13, color: themeProvider.themeTextColor.withOpacity(0.7))),
            Expanded(
              child: Text('${customer.city}, ${customer.district}', overflow: TextOverflow.ellipsis,
                   style: GoogleFonts.poppins(fontSize: 12, color: themeProvider.themeTextColor.withOpacity(0.7))),
            ),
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
class CustomerSelectionWidget extends StatelessWidget {
  
  final double? fontSize;

  const CustomerSelectionWidget({
    Key? key,

    this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider=Provider.of<ThemeProvider>(context);
    final languageProvider=Provider.of<LanguageProvider>(context);
    final customerProvider = Provider.of<CustomerProvider>(context);

  
    final double textSize = fontSize ?? 14;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        children: [
          // SALES
          Expanded(
            child: GestureDetector(
              onTap: () => customerProvider.selectCustomer(),
              child:customerProvider.isCustomer? GlassContainer(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 14),
                child: Center(
                  child: Text(
                    'Customers',
                    style: GoogleFonts.poppins(
                      fontSize: textSize,
                      fontWeight: FontWeight.w500,
                      color: customerProvider.isCustomer ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                    ),
                  ),
                ),
              ):Center(
                child: Text(
                      'Customers',
                      style: GoogleFonts.poppins(
                        fontSize: textSize,
                        fontWeight: FontWeight.w500,
                        color: customerProvider.isCustomer ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                      ),
                    ),
              ),
            ),
          ),
            
          // SALES RETURN
          Expanded(
            child: GestureDetector(
              onTap: () => customerProvider.selectPurchaseOrders(),
              child:customerProvider.isPurchaseOrder? GlassContainer(padding: EdgeInsets.symmetric(horizontal: 10,vertical: 14),
                child: Center(
                  child: Text(
                    'Sale Orders',
                    style: GoogleFonts.poppins(
                      fontSize: textSize,
                      fontWeight: FontWeight.w500,
                      color: customerProvider.isPurchaseOrder ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                    ),
                  ),
                ),
              ):Center(
                child: Text(
                    'Sale Orders',
                    style: GoogleFonts.poppins(
                      fontSize: textSize,
                      fontWeight: FontWeight.w500,
                      color: customerProvider.isPurchaseOrder ? themeProvider.themeTextColor : themeProvider.themeTextColor.withOpacity(0.7),
                    ),
                  ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}