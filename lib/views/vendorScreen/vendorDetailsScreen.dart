// screens/vendor_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/models/vendorModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/vendorScreen/addPurchaseOrderScreen.dart';
import 'package:saletrack/views/vendorScreen/editVendorDetailScreen.dart';

class VendorDetailScreen extends StatelessWidget {
  final Vendor vendor;
  const VendorDetailScreen({Key? key, required this.vendor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      // appBar: AppBar(title: Text(vendor.name)),
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [
              GlassContainer(
                margin: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        color: themeProvider.themeTextColor,
                      ),
                    ),
                    Text(
                      vendor.name,
                      style: TextStyle(
                        color: themeProvider.themeTextColor,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(width: 20),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GlassContainer(
                        borderRadius: 16,
                        child: Column(
                          children: [
                            _InfoRow(
                              icon: Icons.person,
                              label: 'Name',
                              value: vendor.name,
                            ),
                            _InfoRow(
                              icon: Icons.phone,
                              label: 'Phone',
                              value: vendor.phone,
                            ),
                            _InfoRow(
                              icon: Icons.email,
                              label: 'Email',
                              value: vendor.email,
                            ),
                            // Replace the address _InfoRow with these:
_InfoRow(icon: Icons.location_city, label: 'City', value: vendor.city),
_InfoRow(icon: Icons.directions, label: 'Road', value: vendor.roadName),
_InfoRow(icon: Icons.map, label: 'District', value: vendor.district),
_InfoRow(icon: Icons.public, label: 'State', value: vendor.state),
_InfoRow(icon: Icons.numbers, label: 'Pin', value: vendor.pinCode),
                            if (vendor.gstNo != null)
                              _InfoRow(
                                icon: Icons.credit_card,
                                label: 'GST No',
                                value: vendor.gstNo!,
                              ),
                          ],
                        ),
                      ),
                      const Spacer(),

                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        EditVendorScreen(vendor: vendor),
                                  ),
                                );
                              },
                              child: GlassContainer(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Icon(
                                    //   LucideIcons.pen,
                                    //   color: themeProvider.themeTextColor
                                    //       .withOpacity(0.8),
                                    // ),
                                    // SizedBox(width: 10),
                                    Text(
                                      'Edit Vendor',
                                      style: TextStyle(
                                        color: themeProvider.themeTextColor,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width:15),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        AddPurchaseOrderScreen(),
                                  ),
                                );
                                
                              },
                              child: GlassContainer(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    // Icon(
                                    //   LucideIcons.pen,
                                    //   color: themeProvider.themeTextColor
                                    //       .withOpacity(0.8),
                                    // ),
                                    // SizedBox(width: 10),
                                    Text(
                                      'Go To Order',
                                      style: TextStyle(
                                        color: themeProvider.themeTextColor,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // ElevatedButton.icon(
                      //   onPressed: () {
                      //     // TODO: Navigate to Edit
                      //   },
                      //   icon: const Icon(Icons.edit),
                      //   label: const Text('Edit Vendor'),
                      //   style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                      // ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: GlassContainer(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: themeProvider.themeTextColor.withOpacity(0.7),
            ),
            const SizedBox(width: 8),
            Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: themeProvider.themeTextColor.withOpacity(0.8),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                value,
                style: TextStyle(
                  color: themeProvider.themeTextColor.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
