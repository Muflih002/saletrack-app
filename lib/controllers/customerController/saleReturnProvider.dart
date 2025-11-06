import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:saletrack/models/customersModels/saleModel.dart';
import 'package:saletrack/models/customersModels/saleReturnModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SaleReturnProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ---------- Controllers ----------
  final TextEditingController refundAmountCtrl = TextEditingController();
  final TextEditingController notesCtrl = TextEditingController();

  // ---------- Sale Data ----------
  SaleModel? _selectedSale;
  SaleModel? get selectedSale => _selectedSale;

  // ---------- Return Products ----------
  final List<Map<String, dynamic>> _returnProducts = [];
  List<Map<String, dynamic>> get returnProducts => _returnProducts;

  // ---------- Return Reason ----------
  String _returnReason = 'damaged';
  String get returnReason => _returnReason;

  // ---------- Refund Method ----------
  String _refundMethod = 'cash';
  String get refundMethod => _refundMethod;

  // ---------- Totals ----------
  double _returnAmount = 0.0;
  double _returnGst = 0.0;
  double get returnAmount => _returnAmount - _returnGst;
  double get returnGst => _returnGst;
  double get totalReturnAmount => _returnAmount;

  double get refundRemainingAmount {
    if (_selectedSale == null) return 0;
    final refund = double.tryParse(refundAmountCtrl.text) ?? 0;
    return totalReturnAmount - refund;
  }

  String get refundStatus {
    if (_selectedSale == null) return 'pending';
    final refund = double.tryParse(refundAmountCtrl.text) ?? 0;
    if (refund >= totalReturnAmount) return 'completed';
    if (refund > 0) return 'partial';
    return 'pending';
  }

  // ---------- Loading State ----------
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // ---------- Load Sale ----------
  void loadSale(SaleModel sale) {
    _selectedSale = sale;
    _returnProducts.clear();
    _returnAmount = 0.0;
    _returnGst = 0.0;
    refundAmountCtrl.clear();
    notesCtrl.clear();
    _returnReason = 'damaged';
    _refundMethod = 'cash';
    
    // Initialize all products with return quantity 0
    for (final product in sale.products) {
      _returnProducts.add({
        'productId': product['productId'],
        'productName': product['productName'],
        'productArabicName': product['productArabicName'],
        'itemCode': product['itemCode'],
        'originalQuantity': int.tryParse(product['quantity'] ?? '0') ?? 0,
        'returnQuantity': 0,
        'price': double.tryParse(product['price'] ?? '0') ?? 0.0,
        'gstRate': double.tryParse(product['gstRate'] ?? '0') ?? 0.0,
      });
    }
    
    notifyListeners();
  }

  // ---------- Set Return Reason ----------
  void setReturnReason(String reason) {
    _returnReason = reason;
    notifyListeners();
  }

  // ---------- Set Refund Method ----------
  void setRefundMethod(String method) {
    _refundMethod = method;
    notifyListeners();
  }

  // ---------- Update Return Quantity ----------
  void updateReturnQuantity(int index, int quantity) {
    if (index < 0 || index >= _returnProducts.length) return;
    
    final originalQty = _returnProducts[index]['originalQuantity'] as int;
    if (quantity < 0) quantity = 0;
    if (quantity > originalQty) quantity = originalQty;
    
    _returnProducts[index]['returnQuantity'] = quantity;
    _calculateTotals();
    notifyListeners();
  }

  // ---------- Calculate Totals ----------
  void _calculateTotals() {
    _returnAmount = 0.0;
    _returnGst = 0.0;

    for (final product in _returnProducts) {
      final returnQty = product['returnQuantity'] as int;
      if (returnQty > 0) {
        final price = product['price'] as double;
        final gstRate = product['gstRate'] as double;
        
        final lineTotal = returnQty * price;
        final lineGst = gstRate * returnQty;
        
        _returnAmount += lineTotal;
        _returnGst += lineGst;
      }
    }

    // Auto-fill refund amount
    refundAmountCtrl.text = totalReturnAmount.toStringAsFixed(2);
  }

  // ---------- Update Refund Amount ----------
  void updateRefundAmount(String value) {
    notifyListeners();
  }

  // ---------- Create Sale Return ----------
  Future<bool> createSaleReturn(BuildContext context) async {
    if (_selectedSale == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No sale selected')),
      );
      return false;
    }

    // Get products with return quantity > 0
    final returningProducts = _returnProducts
        .where((p) => (p['returnQuantity'] as int) > 0)
        .toList();

    if (returningProducts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one product to return')),
      );
      return false;
    }

    final refundAmount = double.tryParse(refundAmountCtrl.text) ?? 0;
    if (refundAmount < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid refund amount')),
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

      // Create return ID
      final returnId = DateTime.now().millisecondsSinceEpoch.toString();
      final returnInvoiceNumber =
          'PR/${DateTime.now().year}-${(DateTime.now().month).toString().padLeft(2, '0')}/$returnId';

      // Prepare returned products list
      final List<Map<String, String>> returnedProductsList = returningProducts.map((p) {
        final returnQty = p['returnQuantity'] as int;
        final price = p['price'] as double;
        final gstRate = p['gstRate'] as double;
        final lineTotal = returnQty * price;
        final lineGst = gstRate * returnQty;

        return {
          'productId': p['productId'].toString(),
          'productName': p['productName'].toString(),
          'productArabicName': p['productArabicName'].toString(),
          'itemCode': p['itemCode'].toString(),
          'returnQuantity': returnQty.toString(),
          'price': price.toStringAsFixed(2),
          'gstRate': gstRate.toStringAsFixed(2),
          'lineTotal': lineTotal.toStringAsFixed(2),
          'lineGst': lineGst.toStringAsFixed(2),
          'lineGrand': lineTotal.toStringAsFixed(2),
        };
      }).toList();

      // Add stock back to inventory
      final batch = _firestore.batch();
      for (final p in returningProducts) {
        final snap = await _firestore
            .collection('PRODUCTS')
            .where('productId', isEqualTo: p['productId'])
            .limit(1)
            .get();

        if (snap.docs.isNotEmpty) {
          final doc = snap.docs.first;
          final curQty = (doc['quantity'] as int?) ?? 0;
          final returnQty = p['returnQuantity'] as int;
          batch.update(doc.reference, {'quantity': curQty + returnQty});
        }
      }

      // Create sale return
      final saleReturn = SaleReturnModel(
        id: returnId,
        saleId: _selectedSale!.id,
        orderId: _selectedSale!.orderId,
        invoiceNumber: _selectedSale!.invoiceNumber,
        returnInvoiceNumber: returnInvoiceNumber,
        customerId: _selectedSale!.customerId,
        customerName: _selectedSale!.customerName,
        customerPhone: _selectedSale!.customerPhone,
        customerGst: _selectedSale!.customerGst,
        customerAddress: _selectedSale!.customerAddress,
        returnedProducts: returnedProductsList,
        returnDate: DateTime.now(),
        originalSaleDate: _selectedSale!.saleDate,
        returnAmount: _returnAmount,
        returnGst: _returnGst,
        totalReturnAmount: totalReturnAmount,
        refundAmount: refundAmount,
        refundStatus: refundStatus,
        refundMethod: _refundMethod,
        returnReason: _returnReason,
        notes: notesCtrl.text.trim(),
        processedById: userId,
        processedByName: userName,
        processedByPhone: userPhone,
        isStockReturned: true,
      );

      // Save to Firestore
      batch.set(
        _firestore.collection('SALES_RETURNS').doc(returnId),
        saleReturn.toJson(),
      );

      // Update sale with return reference
      batch.update(
        _firestore.collection('SALES').doc(_selectedSale!.id),
        {
          'hasReturn': true,
          'returnId': returnId,
        },
      );

      await batch.commit();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sale return created successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      // Clear data
      clear();
      return true;
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------- Stream Sale Returns ----------
  Stream<List<SaleReturnModel>> streamSaleReturns() {
    return _firestore
        .collection('SALES_RETURNS')
        .orderBy('returnDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => SaleReturnModel.fromJson(doc.data()))
            .toList());
  }

  // ---------- Clear ----------
  void clear() {
    _selectedSale = null;
    _returnProducts.clear();
    _returnAmount = 0.0;
    _returnGst = 0.0;
    refundAmountCtrl.clear();
    notesCtrl.clear();
    _returnReason = 'damaged';
    _refundMethod = 'cash';
    notifyListeners();
  }

  @override
  void dispose() {
    refundAmountCtrl.dispose();
    notesCtrl.dispose();
    super.dispose();
  }
}