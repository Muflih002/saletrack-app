// screens/customer_detail_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/customerController/customerProvider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/models/customersModels/customerModel.dart';
import 'package:saletrack/views/customersScreen/addSaleOrderScreen.dart';
import 'package:saletrack/views/customersScreen/editCustomerDetailScreen.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class CustomerDetailScreen extends StatelessWidget {
  final Customer customer;
  const CustomerDetailScreen({Key? key, required this.customer}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CustomerProvider>(context, listen: false);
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
                      child: GlassContainer( padding: EdgeInsets.all(10), child: Icon(Icons.keyboard_arrow_left, color: themeProvider.themeTextColor)),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Center(
                        child: Text(
                          customer.name,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: themeProvider.themeTextColor,
                            fontSize: 18,
                          ),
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
                            _showDeleteDialog(context, provider, customer.id),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      // CONTACT INFO
                      _DetailCard(
                        title: "Contact Info",
                        children: [
                          _InfoRow(icon: Icons.phone, label: 'Phone', value: customer.phone),
                          _InfoRow(icon: Icons.email, label: 'Email', value: customer.email),
                        ],
                      ),
                      SizedBox(height: 16),

                      // ADDRESS INFO
                      _DetailCard(
                        title: "Address",
                        children: [
                          _InfoRow(icon: Icons.location_city, label: 'City', value: customer.city),
                          _InfoRow(icon: Icons.directions, label: 'Road', value: customer.roadName),
                          _InfoRow(icon: Icons.map, label: 'District', value: customer.district),
                          _InfoRow(icon: Icons.public, label: 'State', value: customer.state),
                          _InfoRow(icon: Icons.numbers, label: 'PIN', value: customer.pinCode),
                        ],
                      ),

                      if (customer.gstNo != null) ...[
                        SizedBox(height: 16),
                        _DetailCard(
                          title: "Business Info",
                          children: [
                            _InfoRow(icon: Icons.credit_card, label: 'GST No', value: customer.gstNo!),
                          ],
                        ),
                      ],

                     

                     

                      
                    ],
                  ),
                ),
              ),
               Padding(
                 padding: const EdgeInsets.only(left:  16.0,right: 16,bottom: 16),
                 child: Row(
                          children: [
                            Expanded(
                              child: _ActionBtn(
                                label: "Edit",
                                icon: LucideIcons.pen,
                                onTap: () => Navigator.push(
                                  context,
                                  CupertinoPageRoute(builder: (_) => EditCustomerScreen(customer: customer)),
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
                                  CupertinoPageRoute(builder: (_) => AddSaleOrderScreen()),
                                ),
                              ),
                            ),
                          ],
                        ),
               ),
            ],
          ),
        ),
      ),
    );
  }
}

// DELETE DIALOG
void _showDeleteDialog(
  BuildContext context,
  CustomerProvider provider,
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
            provider.deleteCustomer(context, id);
            Navigator.pop(context); // Back to list
          },
          child: const Text('Delete'),
        ),
      ],
    ),
  );
}

// REUSABLE DETAIL CARD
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

// REUSABLE INFO ROW
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: themeProvider.themeTextColor.withOpacity(0.7)),
          SizedBox(width: 10),
          Expanded(
            child: Row(
              children: [
                Text(
                  "$label:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: themeProvider.themeTextColor.withOpacity(0.85),
                  ),
                ),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize: 15,
                      color: themeProvider.themeTextColor.withOpacity(0.85),
                    ),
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

// REUSABLE ACTION BUTTON
class _ActionBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionBtn({required this.label, required this.icon, required this.onTap});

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
            Icon(icon, size: 18, color: themeProvider.themeTextColor.withOpacity(0.9)),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: themeProvider.themeTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
