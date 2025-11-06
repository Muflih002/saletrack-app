import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:saletrack/models/customersModels/orderModel.dart';
import 'package:saletrack/views/productScreen/productScreen.dart';

class EditSaleOrderProvider with ChangeNotifier {
  // ---------- Controllers ----------
  final TextEditingController productNameCtrl = TextEditingController();
  final TextEditingController productArabicCtrl = TextEditingController();
  final TextEditingController itemCodeCtrl = TextEditingController();
  final TextEditingController quantityCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController gstRateCtrl = TextEditingController();
  final TextEditingController totalPriceCtrl = TextEditingController();

  // ---------- Order Data ----------
  String _orderId = '';
  String _customerId = '';
  String _customerName = '';
  String _customerPhone = '';
  String _customerGst = '';
  String _customerRoad = '';
  String _customerCity = '';
  String _customerDistrict = '';
  String _customerState = '';
  String _customerPin = '';
  String _invoiceNumber = '';
  DateTime _orderDate = DateTime.now();
  String _addedById = '';
  String _addedByName = '';
  String _addedByPhone = '';
  String _orderLocation = '';

  // Getters
  String get orderId => _orderId;
  String get customerName => _customerName;
  String get customerPhone => _customerPhone;

  // ---------- Product Selection ----------
  String selectedProductId = '';

  // ---------- Products ----------
  final List<Map<String, String>> _products = [];
  List<Map<String, String>> get products => _products;

  // ---------- Totals ----------
  double _totalAmount = 0.0;
  double _totalGst = 0.0;
  double get totalAmount => _totalAmount - _totalGst;
  double get totalGst => _totalGst;
  double get grandTotal => _totalAmount;

  // ---------- Misc ----------
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ---------- Load Order ----------
  void loadOrder(OrderModel order) {
    _orderId = order.id;
    _customerId = order.customerId;
    _customerName = order.customerName;
    _customerPhone = order.customerPhone;
    _customerGst = order.customerGst;
    _customerRoad = order.customerRoad;
    _customerCity = order.customerCity;
    _customerDistrict = order.customerDistrict;
    _customerState = order.customerState;
    _customerPin = order.customerPin;
    _invoiceNumber = order.invoiceNumber;
    _orderDate = order.orderDate;
    _addedById = order.addedById;
    _addedByName = order.addedByName;
    _addedByPhone = order.addedByPhone;
    _orderLocation = order.orderLocation;

    // Load products
    _products.clear();
    _products.addAll(List<Map<String, String>>.from(order.products));

    // Calculate totals
    _totalAmount = order.totalAmount;
    _totalGst = order.totalGst;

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
    totalPriceCtrl.text = lineTotal.toStringAsFixed(2);
  }

  // ---------- Add Product ----------
  void addProduct(BuildContext context) {
    final qty = int.tryParse(quantityCtrl.text) ?? 0;
    final price = double.tryParse(priceCtrl.text) ?? 0.0;
    final gstPct = double.tryParse(gstRateCtrl.text) ?? 0.0;

    if (qty <= 0 || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid quantity and price')),
      );
      return;
    }

    final lineTotal = qty * price;
    final lineGst = gstPct * qty;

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
      'lineGrand': lineTotal.toStringAsFixed(2),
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

  // ---------- Update Order ----------
  Future<bool> updateOrder(BuildContext context) async {
    if (_products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add at least one product')),
      );
      return false;
    }

    _isLoading = true;
    notifyListeners();

    try {
      // Get the original order to calculate stock differences
      final originalOrderDoc = await _firestore
          .collection('SALE_ORDERS')
          .doc(_orderId)
          .get();

      if (!originalOrderDoc.exists) {
        throw 'Order not found';
      }

      final originalOrder = OrderModel.fromJson(
        originalOrderDoc.data() as Map<String, dynamic>,
      );

      final batch = _firestore.batch();

      // Restore stock from original order
      for (final p in originalOrder.products) {
        final snap = await _firestore
            .collection('PRODUCTS')
            .where('productId', isEqualTo: p['productId'])
            .limit(1)
            .get();

        if (snap.docs.isNotEmpty) {
          final doc = snap.docs.first;
          final curQty = (doc['quantity'] as int?) ?? 0;
          final orderQty = int.tryParse(p['quantity'] ?? '0') ?? 0;
          batch.update(doc.reference, {'quantity': curQty + orderQty});
        }
      }

      // Reduce stock for new products
      for (final p in _products) {
        final snap = await _firestore
            .collection('PRODUCTS')
            .where('productId', isEqualTo: p['productId'])
            .limit(1)
            .get();

        if (snap.docs.isEmpty) {
          throw 'Product ${p['productName']} not found';
        }

        final doc = snap.docs.first;
        final curQty = (doc['quantity'] as int?) ?? 0;
        final orderQty = int.tryParse(p['quantity'] ?? '0') ?? 0;

        if (curQty < orderQty) {
          throw 'Not enough stock for ${p['productName']}. Available: $curQty';
        }

        batch.update(doc.reference, {'quantity': curQty - orderQty});
      }

      // Update Order document
      final updatedOrder = OrderModel(
        id: _orderId,
        customerId: _customerId,
        customerName: _customerName,
        customerPhone: _customerPhone,
        customerGst: _customerGst,
        customerRoad: _customerRoad,
        customerCity: _customerCity,
        customerDistrict: _customerDistrict,
        customerState: _customerState,
        customerPin: _customerPin,
        products: List.from(_products),
        orderDate: _orderDate,
        totalAmount: _totalAmount,
        totalGst: _totalGst,
        grandTotal: grandTotal,
        addedById: _addedById,
        addedByName: _addedByName,
        addedByPhone: _addedByPhone,
        invoiceNumber: _invoiceNumber,
        orderLocation: _orderLocation,
        isSaled: false,
      );

      batch.update(
        _firestore.collection('SALE_ORDERS').doc(_orderId),
        updatedOrder.toJson(),
      );

      await batch.commit();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order updated successfully!')),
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
    super.dispose();
  }
}