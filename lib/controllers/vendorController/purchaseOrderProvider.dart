import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:saletrack/models/purchaseModels/orderModel.dart';
import 'package:saletrack/models/purchaseModels/vendorModel.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AddPurchaseOrderProvider with ChangeNotifier {
  // ---------- Controllers ----------
  final TextEditingController productNameCtrl = TextEditingController();
  final TextEditingController productArabicCtrl = TextEditingController();
  final TextEditingController itemCodeCtrl = TextEditingController();
  final TextEditingController quantityCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController gstRateCtrl = TextEditingController();
  final TextEditingController totalPriceCtrl = TextEditingController();

  // ---------- Vendor ----------
  Vendor? selectedVendor;
  String selectedProductId = '';

  // ---------- Products ----------
  final List<Map<String, String>> _products = [];
  List<Map<String, String>> get products => _products;

  // ---------- Totals ----------
  double _totalAmount = 0.0;   // without GST
  double _totalGst = 0.0;
  double get totalAmount => _totalAmount-(_totalGst);
  double get totalGst => _totalGst;
  double get grandTotal => _totalAmount;

  // ---------- Misc ----------
  DateTime selectedDate = DateTime.now();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  Timer? _debounce;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ---------- Vendor Selection ----------
  void setVendor(Vendor vendor) {
    selectedVendor = vendor;
    notifyListeners();
  }

  // ---------- Product Selection ----------
  void selectProduct(Product product) {
    selectedProductId = product.id;
    productNameCtrl.text = product.name;
    productArabicCtrl.text = product.nameInArabic;
    itemCodeCtrl.text = product.itemCode;
    priceCtrl.text = product.totalAmount.toStringAsFixed(2);
    gstRateCtrl.text = product.saleTaxRate.toStringAsFixed(2);
    quantityCtrl.clear();
    totalPriceCtrl.clear();
    notifyListeners();
  }

  // ---------- Calculations ----------
  void calculateTotals() {
    final qty = int.tryParse(quantityCtrl.text) ?? 0;
    final price = double.tryParse(priceCtrl.text) ?? 0.0;
    final gstPct = double.tryParse(gstRateCtrl.text) ?? 0.0;

    if (qty <= 0 || price <= 0) {
      totalPriceCtrl.clear();
      return;
    }

    final lineTotal = qty * price;
    final lineGst = gstPct * qty;

    totalPriceCtrl.text = (lineTotal).toStringAsFixed(2);
  }

  // ---------- Stock Check (debounced) ----------
  Future<void> checkStock(BuildContext context) async {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final qty = int.tryParse(quantityCtrl.text) ?? 0;
      if (selectedProductId.isEmpty || qty == 0) return;

      final snap = await _firestore
          .collection('PRODUCTS')
          .where('productId', isEqualTo: selectedProductId)
          .limit(1)
          .get();

      if (snap.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Product not found!')),
        );
        return;
      }

      final current = snap.docs.first['quantity'] as int;
      if (qty > current) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Not enough stock! Available: $current')),
        );
      }
    });
  }

  // ---------- Add Product ----------
  void addProduct(BuildContext context) {
    final qty = int.tryParse(quantityCtrl.text) ?? 0;
    final price = double.tryParse(priceCtrl.text) ?? 0.0;
    final gstPct = double.tryParse(gstRateCtrl.text) ?? 0.0;

    if (qty <= 0 || price <= 0) return;

    final lineTotal = qty * price;
    final lineGst =  gstPct * qty;

    _products.add({
      'productId': selectedProductId,
      'productName': productNameCtrl.text,
      'productArabicName': productArabicCtrl.text,
      'itemCode': itemCodeCtrl.text,
      'quantity': qty.toString(),
      'price': price.toStringAsFixed(2),
      'gstRate': gstPct.toStringAsFixed(2),
      'lineTotal': lineTotal.toStringAsFixed(2),
      'lineGst': lineGst.toStringAsFixed(2),
      'lineGrand': (lineTotal).toStringAsFixed(2),
    });

    _totalAmount += lineTotal;
    _totalGst += lineGst;

    clearProductFields();
    notifyListeners();
  }

  // ---------- Remove Product ----------
  void removeProduct(int index) {
    final removed = _products.removeAt(index);
    final lineTotal = double.tryParse(removed['lineTotal'] ?? '0') ?? 0;
    final lineGst = double.tryParse(removed['lineGst'] ?? '0') ?? 0;
    _totalAmount -= lineTotal;
    _totalGst -= lineGst;
    notifyListeners();
  }

  // ---------- Clear Product ----------
  void clearProductFields() {
    selectedProductId = '';
    productNameCtrl.clear();
    productArabicCtrl.clear();
    itemCodeCtrl.clear();
    quantityCtrl.clear();
    priceCtrl.clear();
    gstRateCtrl.clear();
    totalPriceCtrl.clear();
    notifyListeners();
  }

  // ---------- Save Order ----------
  Future<bool> saveOrder(BuildContext context) async {
    if (selectedVendor == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a vendor')),
      );
      return false;
    }

    if (_products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one product')),
      );
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId') ?? '';
      final userName = prefs.getString('userName') ?? '';
      final userPhone = prefs.getString('userPhone') ?? '';

      // ---- Reduce stock for each product ----
      final batch = _firestore.batch();
      for (final p in _products) {
        final snap = await _firestore
            .collection('PRODUCTS')
            .where('productId', isEqualTo: p['productId'])
            .limit(1)
            .get();

        if (snap.docs.isEmpty) throw 'Product ${p['productName']} not found';
        final doc = snap.docs.first;
        final curQty = (doc['quantity'] as int?) ?? 0;
        final orderQty = int.tryParse(p['quantity'] ?? '0') ?? 0;
        batch.update(doc.reference, {'quantity': curQty - orderQty});
      }

      // ---- Create Order document ----
      final orderId = DateTime.now().millisecondsSinceEpoch.toString();
      final order = OrderModel(
        id: orderId,
        vendorId: selectedVendor!.id,
        vendorName: selectedVendor!.name,
        vendorPhone: selectedVendor!.phone,
        vendorGst: selectedVendor!.gstNo ?? '',
        vendorRoad: selectedVendor!.roadName,
        vendorCity: selectedVendor!.city,
        vendorDistrict: selectedVendor!.district,
        vendorState: selectedVendor!.state,
        vendorPin: selectedVendor!.pinCode,
        products: List.from(_products),
        orderDate: selectedDate,
        totalAmount: _totalAmount,
        totalGst: _totalGst,
        grandTotal: grandTotal,
        addedById: userId,
        addedByName: userName,
        addedByPhone: userPhone,
        invoiceNumber:
            'PO/${DateTime.now().year}-${(DateTime.now().month).toString().padLeft(2, '0')}/$orderId',
        orderLocation: '',
        isPurchased: false,
      );

      batch.set(_firestore.collection('ORDERS').doc(orderId), order.toJson());
      await batch.commit();

      // ---- Reset UI ----
      _products.clear();
      _totalAmount = 0;
      _totalGst = 0;
      selectedVendor = null;
      clearProductFields();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order created successfully!')),
      );
      return true;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    productNameCtrl.dispose();
    productArabicCtrl.dispose();
    itemCodeCtrl.dispose();
    quantityCtrl.dispose();
    priceCtrl.dispose();
    gstRateCtrl.dispose();
    totalPriceCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}