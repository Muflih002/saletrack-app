import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saletrack/models/purchaseModels/vendorModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VendorProvider extends ChangeNotifier {
  // Controllers
  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final roadNameCtrl = TextEditingController();
  final districtCtrl = TextEditingController();
  final stateCtrl = TextEditingController();
  final pinCodeCtrl = TextEditingController();
  final gstCtrl = TextEditingController();

  // Firestore Instance
  final _firestore = FirebaseFirestore.instance;
  final _vendorsRef = FirebaseFirestore.instance.collection('vendors');

  // State
  List<Vendor> _filteredVendors = [];
  bool _isLoading = false;
  String _searchQuery = '';

  List<Vendor> get vendors => _filteredVendors;
  bool get isLoading => _isLoading;
  bool get isEmpty => _filteredVendors.isEmpty && !_isLoading;

  VendorProvider() {
    _loadVendors();
    phoneCtrl.addListener(_enforceSaudiPrefix);
  }
  String _selectedType = 'vendors'; // 'sales' or 'salesreturn'

  String get selectedType => _selectedType;
 bool get isVendor => _selectedType == 'vendors';
  bool get isPurchaseOrder => _selectedType == 'purchaseOrders';

  // Select sales
  void selectVendor() {
    if (_selectedType != 'vendors') {
      _selectedType = 'vendors';
      notifyListeners();
    }
  }
  // Select sales return
  void selectPurchaseOrders() {
    if (_selectedType != 'purchaseOrders') {
      _selectedType = 'purchaseOrders';
      notifyListeners();
    }
  }

  // Toggle between sales and sales return
  void toggle() {
    _selectedType = _selectedType == 'vendors' ? 'purchaseOrders' : 'vendors';
    notifyListeners();
  }

  // Set specific type
  void setType(String type) {
    if (type == 'vendors' || type == 'purchaseOrders') {
      _selectedType = type;
      notifyListeners();
    }
  }

  // Reset to default (sales)
  void reset() {
    _selectedType = 'vendors';
    notifyListeners();
  }
  void _enforceSaudiPrefix() {
    final current = phoneCtrl.text;
    if (!current.startsWith('+966')) {
      final sanitized = current.replaceFirst(RegExp(r'^\+?966'), '');
      final updated = '+966$sanitized';
      phoneCtrl.value = TextEditingValue(
        text: updated,
        selection: TextSelection.collapsed(offset: updated.length),
      );
    }
  }

 Future<void> _loadVendors() async {
  _isLoading = true;
  notifyListeners();

  try {
    // Get current user info from SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    final companyId = prefs.getString('companyId');

    if (userId == null || companyId == null) {
      debugPrint('User ID or Company ID not found in SharedPreferences');
      _filteredVendors = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    // Query Firestore with both filters
    final snapshot = await _vendorsRef
        // .where('addedById', isEqualTo: userId)
        .where('addedByCompanyId', isEqualTo: companyId)
        .get();

    _filteredVendors = snapshot.docs
        .map((doc) => Vendor.fromFirestore(doc))
        .toList();

    debugPrint('Loaded ${_filteredVendors.length} vendors for user: $userId, company: $companyId');
  } catch (e) {
    debugPrint('Error loading vendors: $e');
    _filteredVendors = [];
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

  Future<void> refresh() => _loadVendors();

  void search(String query) {
    _searchQuery = query.toLowerCase();
    _filteredVendors = vendors.where((v) {
      return v.name.toLowerCase().contains(_searchQuery) ||
             v.phone.contains(_searchQuery) ||
             (v.gstNo?.contains(_searchQuery) ?? false) ||
             v.city.toLowerCase().contains(_searchQuery) ||
             v.district.toLowerCase().contains(_searchQuery);
    }).toList();
    notifyListeners();
  }

  Future<void> addVendor(BuildContext context) async {
    if (!_validate()) return;
    _isLoading = true;
    notifyListeners();
    try {
       final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    final userPhone = prefs.getString('userPhone');
    final userName = prefs.getString('userName');
    final companyId = prefs.getString('companyId');
    final companyName = prefs.getString('companyName');



      final vendor = Vendor(
        name: nameCtrl.text.trim(),
        phone: phoneCtrl.text.trim(),
        email: emailCtrl.text.trim(),
        city: cityCtrl.text.trim(),
        roadName: roadNameCtrl.text.trim(),
        district: districtCtrl.text.trim(),
        state: stateCtrl.text.trim(),
        pinCode: pinCodeCtrl.text.trim(),
        gstNo: gstCtrl.text.trim().isEmpty ? null : gstCtrl.text.trim(),
        addedById: userId??'UserId', // Replace with actual user ID
        addedByCompanyId: companyId??'company123', // Replace with actual company ID
        addedByCompanyName:companyName?? 'My Company', // Replace with actual company name
        addedByName: userName??'Admin', // Replace with actual user name
        addedByPhone:userPhone?? '+966123456789',
        editedAt: Timestamp.now(),
        editedById: userId??'userId', // Replace with actual user phone
        editedByName: userName??'Admin', // Replace with actual user name
        editedByPhone: userPhone?? '+966123456789',
        createdAt: Timestamp.now()
      );
      await _vendorsRef.add(vendor.toJson());
      _clearForm();
      notifyListeners();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vendor added!'), backgroundColor: Colors.green),
      );
      await _loadVendors();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding vendor: $e'), backgroundColor: Colors.red),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void loadVendorForEdit(Vendor vendor) {
    nameCtrl.text = vendor.name;
    phoneCtrl.text = vendor.phone;
    emailCtrl.text = vendor.email;
    cityCtrl.text = vendor.city;
    roadNameCtrl.text = vendor.roadName;
    districtCtrl.text = vendor.district;
    stateCtrl.text = vendor.state;
    pinCodeCtrl.text = vendor.pinCode;
    gstCtrl.text = vendor.gstNo ?? '';
    notifyListeners();
  }

  Future<void> updateVendor(BuildContext context, String vendorId) async {
    print('🔵 Update vendor called with ID: $vendorId');
 
    if (!_validate()) {
      print('❌ Validation failed');
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {

 final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userId');
    final userPhone = prefs.getString('userPhone');
    final userName = prefs.getString('userName');
    final companyId = prefs.getString('companyId');
    final companyName = prefs.getString('companyName');

      
      final updateData = {
        'name': nameCtrl.text.trim(),
        'phone': phoneCtrl.text.trim(),
        'email': emailCtrl.text.trim(),
        'city': cityCtrl.text.trim(),
        'roadName': roadNameCtrl.text.trim(),
        'district': districtCtrl.text.trim(),
        'state': stateCtrl.text.trim(),
        'pinCode': pinCodeCtrl.text.trim(),
        'gstNo': gstCtrl.text.trim().isEmpty ? null : gstCtrl.text.trim(),
        'editedAt':Timestamp.now(),
        'editedById': userId,
        'editedByName': userName,
        'editedByPhone': userPhone,

      };
      print('🔵 Update data: $updateData');
      
      final docSnapshot = await _vendorsRef.doc(vendorId).get();
      if (!docSnapshot.exists) {
        throw Exception('Vendor not found! ID: $vendorId');
      }
      
      await _vendorsRef.doc(vendorId).update(updateData);
      print('✅ Update successful');
      _clearForm();
      notifyListeners();
      
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vendor updated!'), backgroundColor: Colors.green),
      );
      Navigator.of(context).pop();
      await _loadVendors();
    } catch (e) {
      print('❌ Update error: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating vendor: $e'), backgroundColor: Colors.red),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteVendor(BuildContext context, String vendorId) async {
    try {
      await _vendorsRef.doc(vendorId).delete();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vendor deleted'), backgroundColor: Colors.red),
      );
      await _loadVendors();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting vendor: $e'), backgroundColor: Colors.red),
      );
    }
  }

  bool _validate() {
    return nameCtrl.text.trim().isNotEmpty &&
           phoneCtrl.text.trim().length == 13 &&
           RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(emailCtrl.text.trim()) &&
           cityCtrl.text.trim().isNotEmpty &&
           roadNameCtrl.text.trim().isNotEmpty;
  }

  void _clearForm() {
    nameCtrl.clear();
    phoneCtrl.clear();
    emailCtrl.clear();
    cityCtrl.clear();
    roadNameCtrl.clear();
    districtCtrl.clear();
    stateCtrl.clear();
    pinCodeCtrl.clear();
    gstCtrl.clear();
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
    cityCtrl.dispose();
    roadNameCtrl.dispose();
    districtCtrl.dispose();
    stateCtrl.dispose();
    pinCodeCtrl.dispose();
    gstCtrl.dispose();
    super.dispose();
  }
}