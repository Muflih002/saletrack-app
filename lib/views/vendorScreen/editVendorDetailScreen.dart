// screens/edit_vendor_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:saletrack/controllers/themeProvider.dart/themeProvider.dart';
import 'package:saletrack/controllers/vendorController/vendorProvider.dart';
import 'package:saletrack/models/purchaseModels/vendorModel.dart';
import 'package:saletrack/views/navBarScreen/navBarScreen.dart';

class EditVendorScreen extends StatelessWidget {
  static const routeName = '/edit-vendor';
  final Vendor vendor;

  const EditVendorScreen({Key? key, required this.vendor}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    // Load vendor data into provider on first build
    final provider = Provider.of<VendorProvider>(context, listen: false);
    provider.loadVendorForEdit(vendor);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(gradient: themeProvider.themeGradientBGColor),
        child: Column(
          children: [
            SafeArea(
              child: GlassContainer(
                padding: EdgeInsets.symmetric(horizontal: 6,vertical: 6),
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
                      'Edit Vendor',
                      style: GoogleFonts.poppins(
                        color: themeProvider.themeTextColor,
                        fontSize: 18,
                      ),
                    ),
                    GlassContainer(padding: EdgeInsets.all(0),
                      child: IconButton(
                        icon: Icon(
                          LucideIcons.trash2,
                          color: themeProvider.themeTextColor,
                        ),
                        onPressed: () =>
                            _showDeleteDialog(context, provider, vendor.id),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal:  16,vertical: 16),
                child: _EditVendorForm(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(
    BuildContext context,
    VendorProvider provider,
    String id,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Vendor?'),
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
              provider.deleteVendor(context, id);
              Navigator.pop(context); // Back to list
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

class _EditVendorForm extends StatelessWidget {
  const _EditVendorForm();

  @override
  Widget build(BuildContext context) {
    return Consumer2<VendorProvider, ThemeProvider>(
      builder: (context, provider, themeProvider, _) {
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
                        label: 'Vendor Name *',
                        icon: LucideIcons.user, inputFormatters: [],
                        validator: (v) => v!.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),

                      _buildField(
                        context,
                        controller: provider.phoneCtrl,
                        label: 'Phone *',
                        icon: LucideIcons.phone,
                        keyboardType: TextInputType.phone, inputFormatters: [],
                        validator: (v) {
                          if (v!.trim().isEmpty) return 'Required';
                          return v.trim().length == 10
                              ? null
                              : '10 digits only';
                        },
                      ),
                      const SizedBox(height: 16),

                      _buildField(
                        context,
                        controller: provider.emailCtrl,
                        label: 'Email *',
                        icon: LucideIcons.mail,
                        keyboardType: TextInputType.emailAddress, inputFormatters: [],
                        validator: (v) {
                          if (v!.trim().isEmpty) return 'Required';
                          return RegExp(
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                              ).hasMatch(v.trim())
                              ? null
                              : 'Invalid email';
                        },
                      ),
                      const SizedBox(height: 16),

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
      flex: 2,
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
                      const SizedBox(height: 16),

                      _buildField(
                        context,
                        controller: provider.gstCtrl,
                        label: 'GST No *',
                        icon: LucideIcons.creditCard, inputFormatters: [],
                        validator: (v) {
                          if (v!.trim().isEmpty) return null;
                          return RegExp(
                                r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z]{1}[1-9A-Z]{1}Z[0-9A-Z]{1}$',
                              ).hasMatch(v.trim().toUpperCase())
                              ? null
                              : 'Invalid GST';
                        },
                      ),
                      const SizedBox(height: 32),

                      // ElevatedButton.icon(
                      //   onPressed: provider.isLoading
                      //       ? null
                      //       : () => provider.updateVendor(context, provider.vendors
                      //           .firstWhere((v) => v.id == provider.vendors
                      //               .firstWhere((v) => v.name == provider.nameCtrl.text)
                      //               .id)
                      //           .id),
                      //   icon: provider.isLoading
                      //       ? const SizedBox(
                      //           height: 16,
                      //           width: 16,
                      //           child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      //         )
                      //       : Icon(LucideIcons.save),
                      //   label: const Text('UPDATE VENDOR'),
                      //   style: ElevatedButton.styleFrom(
                      //     padding: const EdgeInsets.symmetric(vertical: 16),
                      //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: GestureDetector(
                  onTap: () {
                    provider.updateVendor(
                      context,
                      provider.vendors
                          .firstWhere(
                            (v) =>
                                v.id ==
                                provider.vendors
                                    .firstWhere(
                                      (v) => v.name == provider.nameCtrl.text,
                                    )
                                    .id,
                          )
                          .id,
                    );
                  },
                  child: GlassContainer(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          LucideIcons.save,
                          color: themeProvider.themeTextColor.withOpacity(0.8),
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Update Vendor',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: themeProvider.themeTextColor.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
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
    TextInputType? keyboardType,
    int maxLines = 1,
    String? Function(String?)? validator, required List<dynamic> inputFormatters,
  }) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GlassContainer(
      borderRadius: 15,
      padding: EdgeInsets.all(0),
      child: TextFormField(
        style: TextStyle(color: themeProvider.themeTextColor),
        controller: controller,
        cursorColor: themeProvider.themeTextColor,
        keyboardType: keyboardType,
        maxLines: maxLines,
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
