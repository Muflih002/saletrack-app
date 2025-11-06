import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:saletrack/models/customersModels/orderModel.dart';
import 'package:saletrack/models/customersModels/saleModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SaleProvider with ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ---------- Controllers ----------
  final TextEditingController paidAmountCtrl = TextEditingController();
  final TextEditingController notesCtrl = TextEditingController();

  // ---------- Order Data ----------
  OrderModel? _selectedOrder;
  OrderModel? get selectedOrder => _selectedOrder;

  // ---------- Payment ----------
  String _paymentMethod = 'cash';
  String get paymentMethod => _paymentMethod;
String _selectedType = 'sales'; // 'sales' or 'salesreturn'

  String get selectedType => _selectedType;
 bool get isSales => _selectedType == 'sales';
  bool get isSalesReturns => _selectedType == 'salesReturns';

  // Select sales
  void selectSales() {
    if (_selectedType != 'sales') {
      _selectedType = 'sales';
      notifyListeners();
    }
  }
  // Select sales return
  void selectSalesReturn() {
    if (_selectedType != 'salesReturns') {
      _selectedType = 'salesReturns';
      notifyListeners();
    }
  }

  // Toggle between sales and sales return
  void toggle() {
    _selectedType = _selectedType == 'sales' ? 'salesReturns' : 'sales';
    notifyListeners();
  }

  // Set specific type
  void setType(String type) {
    if (type == 'sales' || type == 'salesReturns') {
      _selectedType = type;
      notifyListeners();
    }
  }

  // Reset to default (sales)
  void reset() {
    _selectedType = 'sales';
    notifyListeners();
  }
  double get remainingAmount {
    if (_selectedOrder == null) return 0;
    final paid = double.tryParse(paidAmountCtrl.text) ?? 0;
    return _selectedOrder!.grandTotal - paid;
  }

  String get paymentStatus {
    if (_selectedOrder == null) return 'pending';
    final paid = double.tryParse(paidAmountCtrl.text) ?? 0;
    if (paid >= _selectedOrder!.grandTotal) return 'paid';
    if (paid > 0) return 'partial';
    return 'pending';
  }

  // ---------- Loading State ----------
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // ---------- Sales List ----------
  List<SaleModel> _sales = [];
  List<SaleModel> get sales => _sales;

  // ---------- Load Order ----------
  void loadOrder(OrderModel order) {
    _selectedOrder = order;
    paidAmountCtrl.text = order.grandTotal.toStringAsFixed(2);
    notesCtrl.clear();
    _paymentMethod = 'cash';
    notifyListeners();
  }

  // ---------- Set Payment Method ----------
  void setPaymentMethod(String method) {
    _paymentMethod = method;
    notifyListeners();
  }

  // ---------- Update Paid Amount ----------
  void updatePaidAmount(String value) {
    notifyListeners();
  }

  // ---------- Create Sale ----------
  Future<bool> createSale(BuildContext context) async {
    if (_selectedOrder == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No order selected')),
      );
      return false;
    }

    final paidAmount = double.tryParse(paidAmountCtrl.text) ?? 0;
    if (paidAmount < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid paid amount')),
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

      // Check if sale already exists for this order
      final existingSale = await _firestore
          .collection('SALES')
          .where('orderId', isEqualTo: _selectedOrder!.id)
          .limit(1)
          .get();

      if (existingSale.docs.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Sale already exists for this order!'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }

      // Create sale ID
      final saleId = DateTime.now().millisecondsSinceEpoch.toString();

      // Create customer address string
      final customerAddress =
          '${_selectedOrder!.customerRoad}, ${_selectedOrder!.customerCity}, ${_selectedOrder!.customerDistrict}, ${_selectedOrder!.customerState} - ${_selectedOrder!.customerPin}';

      // Create sale
      final sale = SaleModel.fromOrder(
        saleId: saleId,
        orderId: _selectedOrder!.id,
        invoiceNumber: _selectedOrder!.invoiceNumber,
        customerId: _selectedOrder!.customerId,
        customerName: _selectedOrder!.customerName,
        customerPhone: _selectedOrder!.customerPhone,
        customerGst: _selectedOrder!.customerGst,
        customerAddress: customerAddress,
        products: _selectedOrder!.products,
        orderDate: _selectedOrder!.orderDate,
        totalAmount: _selectedOrder!.totalAmount,
        totalGst: _selectedOrder!.totalGst,
        grandTotal: _selectedOrder!.grandTotal,
        paidAmount: paidAmount,
        paymentMethod: _paymentMethod,
        notes: notesCtrl.text.trim(),
        saleById: userId,
        saleByName: userName,
        saleByPhone: userPhone,
      );

      // Save to Firestore
      await _firestore
          .collection('SALES')
          .doc(saleId)
          .set(sale.toJson());

      // Update order status (optional - you can add a field in OrderModel)
      await _firestore.collection('SALE_ORDERS').doc(_selectedOrder!.id).update({
        'isSaled': true,
        'saleId': saleId,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sale created successfully!'),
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

  // ---------- Fetch All Sales ----------
  Future<void> fetchSales() async {
    _isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('SALES')
          .orderBy('saleDate', descending: true)
          .get();

      _sales = snapshot.docs
          .map((doc) => SaleModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('Error fetching sales: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------- Stream Sales ----------
  Stream<List<SaleModel>> streamSales() {
    return _firestore
        .collection('SALES')
        .orderBy('saleDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => SaleModel.fromJson(doc.data()))
            .toList());
  }

  // ---------- Get Sales by ID ----------
  Future<SaleModel?> getSaleById(String id) async {
    try {
      final doc = await _firestore.collection('SALES').doc(id).get();
      if (doc.exists) {
        return SaleModel.fromJson(doc.data()!);
      }
    } catch (e) {
      debugPrint('Error fetching sale: $e');
    }
    return null;
  }

  // ---------- Update Payment ----------
  Future<bool> updatePayment(
    BuildContext context,
    String saleId,
    double additionalAmount,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final sale = await getSaleById(saleId);
      if (sale == null) {
        throw 'Sale not found';
      }

      final newPaidAmount = sale.paidAmount + additionalAmount;
      final newRemainingAmount = sale.grandTotal - newPaidAmount;
      final newStatus = newPaidAmount >= sale.grandTotal
          ? 'paid'
          : newPaidAmount > 0
              ? 'partial'
              : 'pending';

      await _firestore.collection('SALES').doc(saleId).update({
        'paidAmount': newPaidAmount,
        'remainingAmount': newRemainingAmount,
        'paymentStatus': newStatus,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Payment updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      await fetchSales();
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

  // ---------- Clear ----------
  void clear() {
    _selectedOrder = null;
    paidAmountCtrl.clear();
    notesCtrl.clear();
    _paymentMethod = 'cash';
    notifyListeners();
  }

  @override
  void dispose() {
    paidAmountCtrl.dispose();
    notesCtrl.dispose();
    super.dispose();
  }
}