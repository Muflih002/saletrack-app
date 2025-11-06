// screens/add_vendor_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/customerController/customerProvider.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';
import 'package:saletrack/views/vendorScreen/addPurchaseOrderScreen.dart';

class AddCustomerScreen extends StatelessWidget {
  const AddCustomerScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      //appBar: AppBar(title: const Text('Add Vendor'), centerTitle: true),
      body: Container(
        decoration: BoxDecoration( gradient: themeProvider.themeGradientBGColor),
        child: Column(
          children: [
            
            SafeArea(
              child: GlassContainer(
                padding: EdgeInsets.all(6),
                margin: EdgeInsets.symmetric(horizontal: 16),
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
                          size: 26,
                          color: themeProvider.themeTextColor,
                        ),
                      ),
                    ),
                    // const SizedBox(width: 8),
                    Text(
                      'Add Customer',
                      style: GoogleFonts.poppins(
                        color: themeProvider.themeTextColor,
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(width: 40),
                  ],
                ),
              ),
            ),
            Expanded(
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: _AddCustomerForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Separate widget to use `Consumer` efficiently
class _AddCustomerForm extends StatelessWidget {
  const _AddCustomerForm();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return Consumer<CustomerProvider>(
      builder: (context, provider, child) {
        return Form(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildField(
                        context,
                        controller: provider.nameCtrl,
                        label: 'Customer Name *',
                        icon: Icons.person_outline,
                        validator: (v) => v!.trim().isEmpty ? 'Required' : null,
                        inputFormatters: [],
                      ),
                      const SizedBox(height: 12),

                      _buildField(
                        context,
                        controller: provider.phoneCtrl,
                        label: 'Phone *',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[\d+]')),
                          LengthLimitingTextInputFormatter(13),
                        ],
                        validator: (v) {
                          final digits = v!.replaceAll(RegExp(r'\D'), '');
                          if (digits.isEmpty) return 'Required';
                          return digits.length == 12
                              ? null
                              : 'Must be 9 digits after +966';
                        },
                      ),

                      const SizedBox(height: 12),
                      _buildField(
                        context,
                        controller: provider.emailCtrl,
                        label: 'Email *',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v!.trim().isEmpty) return 'Required';
                          return RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(v.trim())
                              ? null
                              : 'Invalid email';
                        },
                        inputFormatters: [],
                      ),
                      const SizedBox(height: 12),
                     // Replace the address field section with these 5 fields:
_buildField(
  context,
  controller: provider.cityCtrl,
  label: 'City *',
  icon: Icons.location_city,
  validator: (v) => v!.trim().isEmpty ? 'Required' : null,
  inputFormatters: [],
),
const SizedBox(height: 12),
_buildField(
  context,
  controller: provider.roadNameCtrl,
  label: 'Road Name *',
  icon: Icons.directions,
  validator: (v) => v!.trim().isEmpty ? 'Required' : null,
  inputFormatters: [],
),
const SizedBox(height: 12),
_buildField(
  context,
  controller: provider.districtCtrl,
  label: 'District',
  icon: Icons.map,
  inputFormatters: [],
),
const SizedBox(height: 12),
Row(
  children: [
    Expanded(
      flex: 1,
      child: _buildField(
        context,
        controller: provider.stateCtrl,
        label: 'State',
        icon: Icons.public,
        inputFormatters: [],
      ),
    ),
    const SizedBox(width: 12),
    Expanded(
      flex: 1,
      child: _buildField(
        context,
        controller: provider.pinCodeCtrl,
        label: 'Pin Code',
        icon: Icons.numbers,
        keyboardType: TextInputType.number,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(6),
        ],
      ),
    ),
  ],
),
                      const SizedBox(height: 12),
                      _buildField(
                        context,
                        controller: provider.gstCtrl,
                        label: 'GST No (optional)',
                        icon: Icons.credit_card_outlined,
                        validator: (v) {
                          if (v!.trim().isEmpty) return null;
                          return RegExp(r'^[0-9]{15}$').hasMatch(v.trim())
                              ? null
                              : 'Invalid Saudi VAT number';
                        },
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(15),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // ElevatedButton(
                      //   onPressed: provider.isLoading
                      //       ? null
                      //       : () => provider.addVendor(context),
                      //   style: ElevatedButton.styleFrom(
                      //     padding: const EdgeInsets.symmetric(vertical: 16),
                      //     shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(12),
                      //     ),
                      //   ),
                      //   child: provider.isLoading
                      //       ? const SizedBox(
                      //           height: 20,
                      //           width: 20,
                      //           child: CircularProgressIndicator(
                      //             strokeWidth: 2,
                      //             valueColor: AlwaysStoppedAnimation(
                      //               Colors.white,
                      //             ),
                      //           ),
                      //         )
                      //       : const Text(
                      //           'SAVE VENDOR',
                      //           style: TextStyle(
                      //             fontSize: 16,
                      //             fontWeight: FontWeight.bold,
                      //           ),
                      //         ),
                      // ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          provider.addCustomer(context);
                          print('Customer Save button clicked');
                        },
                        child: GlassContainer(
                          child: Center(
                            child: provider.isLoading
                                ? CircularProgressIndicator()
                                : Text(
                                    'Save Customer',
                                    style: TextStyle(
                                      color: themeProvider.themeTextColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    // SizedBox(width: 10),
                    // Expanded(
                    //   child: GestureDetector(
                    //     onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AddPurchaseOrderScreen(),)),
                    //     child: GlassContainer(
                    //       child: Center(
                    //         child: Text(
                    //           'Go To Order',
                    //           style: TextStyle(
                    //             color: themeProvider.themeTextColor,
                    //             fontSize: 16,
                    //             fontWeight: FontWeight.w500,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildField(
    BuildContext context, {
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required List<TextInputFormatter> inputFormatters,
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GlassContainer(
      padding: EdgeInsets.all(0),
      borderRadius: 15,
      child: TextFormField(
        style: TextStyle(color: themeProvider.themeTextColor),
        controller: controller,
        cursorColor: themeProvider.themeTextColor,
        keyboardType: keyboardType,
        maxLines: maxLines,
        inputFormatters: inputFormatters,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: TextStyle(color: themeProvider.themeTextColor),
          prefixIcon: Icon(icon, size: 20, color: themeProvider.themeTextColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
        validator: validator,
      ),
    );
  }
}
