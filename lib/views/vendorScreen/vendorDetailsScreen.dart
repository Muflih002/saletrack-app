import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/models/purchaseModels/vendorModel.dart';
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
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: SafeArea(
          child: Column(
            children: [
              // HEADER
              GlassContainer(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                margin: EdgeInsets.symmetric(horizontal: 16),
                borderRadius: 30,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: GlassContainer(
                        padding: EdgeInsets.all(10),
                        child: Icon(Icons.keyboard_arrow_left,
                            color: themeProvider.themeTextColor),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Center(
                        child: Text(
                          vendor.name,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: themeProvider.themeTextColor),
                        ),
                      ),
                    ),
                    SizedBox(width: 45),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      _DetailCard(
                        title: "Contact Info",
                        children: [
                          _InfoRow(
                              icon: Icons.phone,
                              label: "Phone",
                              value: vendor.phone),
                          _InfoRow(
                              icon: Icons.email,
                              label: "Email",
                              value: vendor.email),
                        ],
                      ),
                      SizedBox(height: 16),

                      _DetailCard(
                        title: "Address",
                        children: [
                          _InfoRow(
                              icon: Icons.location_city,
                              label: "City",
                              value: vendor.city),
                          _InfoRow(
                              icon: Icons.directions,
                              label: "Road",
                              value: vendor.roadName),
                          _InfoRow(
                              icon: Icons.map,
                              label: "District",
                              value: vendor.district),
                          _InfoRow(
                              icon: Icons.public,
                              label: "State",
                              value: vendor.state),
                          _InfoRow(
                              icon: Icons.numbers,
                              label: "PIN",
                              value: vendor.pinCode),
                        ],
                      ),

                      if (vendor.gstNo != null) ...[
                        SizedBox(height: 16),
                        _DetailCard(
                          title: "Business Info",
                          children: [
                            _InfoRow(
                              icon: Icons.credit_card,
                              label: "GST No",
                              value: vendor.gstNo!,
                            ),
                          ],
                        ),
                      ],

                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(
                    left: 16.0, right: 16, bottom: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: _ActionBtn(
                        label: "Edit",
                        icon: LucideIcons.pen,
                        onTap: () => Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => EditVendorScreen(vendor: vendor),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _ActionBtn(
                        label: "Orders",
                        icon: LucideIcons.shoppingCart,
                        onTap: () => Navigator.push(
                          context,
                          CupertinoPageRoute(
                            builder: (_) => AddPurchaseOrderScreen(),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// DETAIL CARD
class _DetailCard extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _DetailCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GlassContainer(
      borderRadius: 20,
      padding: EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: themeProvider.themeTextColor,
              )),
          SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

// INFO ROW
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20,
              color: themeProvider.themeTextColor.withOpacity(0.7)),
          SizedBox(width: 10),
          Expanded(
            child: Row(
              children: [
                Text("$label:",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color:
                            themeProvider.themeTextColor.withOpacity(0.85))),
                SizedBox(width: 6),
                Expanded(
                  child: Text(value,
                      style: TextStyle(
                          fontSize: 15,
                          color: themeProvider.themeTextColor
                              .withOpacity(0.85))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ACTION BUTTON
class _ActionBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _ActionBtn(
      {required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return GestureDetector(
      onTap: onTap,
      child: GlassContainer(
        borderRadius: 30,
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon,
                size: 18,
                color: themeProvider.themeTextColor.withOpacity(0.9)),
            SizedBox(width: 8),
            Text(label,
                style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: themeProvider.themeTextColor)),
          ],
        ),
      ),
    );
  }
}
