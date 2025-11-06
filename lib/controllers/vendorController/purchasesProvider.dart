import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:saletrack/models/purchaseModels/orderModel.dart';
import 'package:saletrack/models/purchaseModels/purchaseModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PurchaseProvider with ChangeNotifier {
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
String _selectedType = 'purchases'; // 'sales' or 'salesreturn'

  String get selectedType => _selectedType;
 bool get isPurchases => _selectedType == 'purchases';
  bool get isPurchaseReturns => _selectedType == 'purchaseReturns';

  // Select sales
  void selectPurchases() {
    if (_selectedType != 'purchases') {
      _selectedType = 'purchases';
      notifyListeners();
    }
  }
  // Select sales return
  void selectPurchaseReturn() {
    if (_selectedType != 'purchaseReturns') {
      _selectedType = 'purchaseReturns';
      notifyListeners();
    }
  }

  // Toggle between sales and sales return
  void toggle() {
    _selectedType = _selectedType == 'purchases' ? 'purchaseReturns' : 'purchases';
    notifyListeners();
  }

  // Set specific type
  void setType(String type) {
    if (type == 'purchases' || type == 'purchaseReturns') {
      _selectedType = type;
      notifyListeners();
    }
  }

  // Reset to default (sales)
  void reset() {
    _selectedType = 'purchases';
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

  // ---------- Purchases List ----------
  List<PurchaseModel> _purchases = [];
  List<PurchaseModel> get purchases => _purchases;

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

  // ---------- Create Purchase ----------
  Future<bool> createPurchase(BuildContext context) async {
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

      // Check if purchase already exists for this order
      final existingPurchase = await _firestore
          .collection('PURCHASES')
          .where('orderId', isEqualTo: _selectedOrder!.id)
          .limit(1)
          .get();

      if (existingPurchase.docs.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Purchase already exists for this order!'),
            backgroundColor: Colors.orange,
          ),
        );
        return false;
      }

      // Create purchase ID
      final purchaseId = DateTime.now().millisecondsSinceEpoch.toString();

      // Create vendor address string
      final vendorAddress =
          '${_selectedOrder!.vendorRoad}, ${_selectedOrder!.vendorCity}, ${_selectedOrder!.vendorDistrict}, ${_selectedOrder!.vendorState} - ${_selectedOrder!.vendorPin}';

      // Create purchase
      final purchase = PurchaseModel.fromOrder(
        purchaseId: purchaseId,
        orderId: _selectedOrder!.id,
        invoiceNumber: _selectedOrder!.invoiceNumber,
        vendorId: _selectedOrder!.vendorId,
        vendorName: _selectedOrder!.vendorName,
        vendorPhone: _selectedOrder!.vendorPhone,
        vendorGst: _selectedOrder!.vendorGst,
        vendorAddress: vendorAddress,
        products: _selectedOrder!.products,
        orderDate: _selectedOrder!.orderDate,
        totalAmount: _selectedOrder!.totalAmount,
        totalGst: _selectedOrder!.totalGst,
        grandTotal: _selectedOrder!.grandTotal,
        paidAmount: paidAmount,
        paymentMethod: _paymentMethod,
        notes: notesCtrl.text.trim(),
        receivedById: userId,
        receivedByName: userName,
        receivedByPhone: userPhone,
      );

      // Save to Firestore
      await _firestore
          .collection('PURCHASES')
          .doc(purchaseId)
          .set(purchase.toJson());

      // Update order status (optional - you can add a field in OrderModel)
      await _firestore.collection('ORDERS').doc(_selectedOrder!.id).update({
        'isPurchased': true,
        'purchaseId': purchaseId,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Purchase created successfully!'),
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

  // ---------- Fetch All Purchases ----------
  Future<void> fetchPurchases() async {
    _isLoading = true;
    notifyListeners();

    try {
      final snapshot = await _firestore
          .collection('PURCHASES')
          .orderBy('purchaseDate', descending: true)
          .get();

      _purchases = snapshot.docs
          .map((doc) => PurchaseModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('Error fetching purchases: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------- Stream Purchases ----------
  Stream<List<PurchaseModel>> streamPurchases() {
    return _firestore
        .collection('PURCHASES')
        .orderBy('purchaseDate', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => PurchaseModel.fromJson(doc.data()))
            .toList());
  }

  // ---------- Get Purchase by ID ----------
  Future<PurchaseModel?> getPurchaseById(String id) async {
    try {
      final doc = await _firestore.collection('PURCHASES').doc(id).get();
      if (doc.exists) {
        return PurchaseModel.fromJson(doc.data()!);
      }
    } catch (e) {
      debugPrint('Error fetching purchase: $e');
    }
    return null;
  }

  // ---------- Update Payment ----------
  Future<bool> updatePayment(
    BuildContext context,
    String purchaseId,
    double additionalAmount,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final purchase = await getPurchaseById(purchaseId);
      if (purchase == null) {
        throw 'Purchase not found';
      }

      final newPaidAmount = purchase.paidAmount + additionalAmount;
      final newRemainingAmount = purchase.grandTotal - newPaidAmount;
      final newStatus = newPaidAmount >= purchase.grandTotal
          ? 'paid'
          : newPaidAmount > 0
              ? 'partial'
              : 'pending';

      await _firestore.collection('PURCHASES').doc(purchaseId).update({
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

      await fetchPurchases();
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