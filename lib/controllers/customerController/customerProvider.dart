import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saletrack/models/customersModels/customerModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CustomerProvider extends ChangeNotifier {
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
  final _customersRef = FirebaseFirestore.instance.collection('customers');

  // State
  List<Customer> _filteredCustomers = [];
  bool _isLoading = false;
  String _searchQuery = '';

  List<Customer> get customers => _filteredCustomers;
  bool get isLoading => _isLoading;
  bool get isEmpty => _filteredCustomers.isEmpty && !_isLoading;

  CustomerProvider() {
    _loadCustomers();
    phoneCtrl.addListener(_enforceSaudiPrefix);
  }
  String _selectedType = 'customers'; // 'sales' or 'salesreturn'

  String get selectedType => _selectedType;
 bool get isCustomer => _selectedType == 'customers';
  bool get isPurchaseOrder => _selectedType == 'purchaseOrders';

  // Select sales
  void selectCustomer() {
    if (_selectedType != 'customers') {
      _selectedType = 'customers';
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
    _selectedType = _selectedType == 'customers' ? 'purchaseOrders' : 'customers';
    notifyListeners();
  }

  // Set specific type
  void setType(String type) {
    if (type == 'customers' || type == 'purchaseOrders') {
      _selectedType = type;
      notifyListeners();
    }
  }

  // Reset to default (sales)
  void reset() {
    _selectedType = 'customers';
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

  Future<void> _loadCustomers() async {
    _isLoading = true;
    notifyListeners();
    try {
      final snapshot = await _customersRef.get();
      _filteredCustomers = snapshot.docs.map((doc) => Customer.fromFirestore(doc)).toList();
    } catch (e) {
      debugPrint('Error loading customers: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() => _loadCustomers();

  void search(String query) {
    _searchQuery = query.toLowerCase();
    _filteredCustomers = customers.where((v) {
      return v.name.toLowerCase().contains(_searchQuery) ||
             v.phone.contains(_searchQuery) ||
             (v.gstNo?.contains(_searchQuery) ?? false) ||
             v.city.toLowerCase().contains(_searchQuery) ||
             v.district.toLowerCase().contains(_searchQuery);
    }).toList();
    notifyListeners();
  }

  Future<void> addCustomer(BuildContext context) async {
    if (!_validate()) return;
    _isLoading = true;
    notifyListeners();
    try {

      final prefs = await SharedPreferences.getInstance();
      final userPhone = prefs.getString('userPhone') ?? '1234567890';
      final userName = prefs.getString('userName') ?? 'Admin';
      final userId = prefs.getString('userId') ?? 'admin123';
      final customer = Customer(
        name: nameCtrl.text.trim(),
        phone: phoneCtrl.text.trim(),
        email: emailCtrl.text.trim(),
        city: cityCtrl.text.trim(),
        roadName: roadNameCtrl.text.trim(),
        district: districtCtrl.text.trim(),
        state: stateCtrl.text.trim(),
        pinCode: pinCodeCtrl.text.trim(),
        gstNo: gstCtrl.text.trim().isEmpty ? null : gstCtrl.text.trim(),
        createdAt: Timestamp.now(),
        addedById: userId, // Replace with actual user ID
        addedByName: userName, // Replace with actual user name
        addedByPhone: userPhone, // Replace with actual user phone
      );
      await _customersRef.add(customer.toJson());
      _clearForm();
      notifyListeners();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Customer added!'), backgroundColor: Colors.green),
      );
      await _loadCustomers();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error adding customer: $e'), backgroundColor: Colors.red),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void loadCustomerForEdit(Customer customer) {
    nameCtrl.text = customer.name;
    phoneCtrl.text = customer.phone;
    emailCtrl.text = customer.email;
    cityCtrl.text = customer.city;
    roadNameCtrl.text = customer.roadName;
    districtCtrl.text = customer.district;
    stateCtrl.text = customer.state;
    pinCodeCtrl.text = customer.pinCode;
    gstCtrl.text = customer.gstNo ?? '';
    notifyListeners();
  }

  Future<void> updateCustomer(BuildContext context, String customerId) async {
    print('🔵 Update customer called with ID: $customerId');
 
    if (!_validate()) {
      print('❌ Validation failed');
      return;
    }
    _isLoading = true;
    notifyListeners();
    try {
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
      };
      print('🔵 Update data: $updateData');
      
      final docSnapshot = await _customersRef.doc(customerId).get();
      if (!docSnapshot.exists) {
        throw Exception('Customers not found! ID: $customerId');
      }
      
      await _customersRef.doc(customerId).update(updateData);
      print('✅ Update successful');
      _clearForm();
      notifyListeners();
      
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Customer updated!'), backgroundColor: Colors.green),
      );
      Navigator.of(context).pop();
      await _loadCustomers();
      notifyListeners();
    } catch (e) {
      print('❌ Update error: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error updating customer: $e'), backgroundColor: Colors.red),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteCustomer(BuildContext context, String customerId) async {
    try {
      await _customersRef.doc(customerId).delete();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Customer deleted'), backgroundColor: Colors.red),
      );
      await _loadCustomers();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting customer: $e'), backgroundColor: Colors.red),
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