import 'package:cloud_firestore/cloud_firestore.dart';

class PurchaseModel {
  final String id;
  final String orderId;              // Reference to OrderModel.id
  final String invoiceNumber;        // From order
  final String vendorId;
  final String vendorName;
  final String vendorPhone;
  final String vendorGst;
  final String vendorAddress;
  final List<Map<String, String>> products;
  final DateTime purchaseDate;
  final DateTime orderDate;
  final double totalAmount;
  final double totalGst;
  final double grandTotal;
  final double paidAmount;
  final double remainingAmount;
  final String paymentStatus;       // 'paid', 'partial', 'pending'
  final String paymentMethod;       // 'cash', 'card', 'upi', 'bank_transfer'
  final String notes;
  final String receivedById;
  final String receivedByName;
  final String receivedByPhone;
  final bool isReceived;            // Stock received or not

  PurchaseModel({
    required this.id,
    required this.orderId,
    required this.invoiceNumber,
    required this.vendorId,
    required this.vendorName,
    required this.vendorPhone,
    required this.vendorGst,
    required this.vendorAddress,
    required this.products,
    required this.purchaseDate,
    required this.orderDate,
    required this.totalAmount,
    required this.totalGst,
    required this.grandTotal,
    required this.paidAmount,
    required this.remainingAmount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.notes,
    required this.receivedById,
    required this.receivedByName,
    required this.receivedByPhone,
    required this.isReceived,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'orderId': orderId,
        'invoiceNumber': invoiceNumber,
        'vendorId': vendorId,
        'vendorName': vendorName,
        'vendorPhone': vendorPhone,
        'vendorGst': vendorGst,
        'vendorAddress': vendorAddress,
        'products': products,
        'purchaseDate': Timestamp.fromDate(purchaseDate),
        'orderDate': Timestamp.fromDate(orderDate),
        'totalAmount': totalAmount,
        'totalGst': totalGst,
        'grandTotal': grandTotal,
        'paidAmount': paidAmount,
        'remainingAmount': remainingAmount,
        'paymentStatus': paymentStatus,
        'paymentMethod': paymentMethod,
        'notes': notes,
        'receivedById': receivedById,
        'receivedByName': receivedByName,
        'receivedByPhone': receivedByPhone,
        'isReceived': isReceived,
      };

  factory PurchaseModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['products'] ?? [];
    final List<Map<String, String>> prod = raw
        .map((e) => Map<String, String>.from(e as Map))
        .toList();

    return PurchaseModel(
      id: json['id']?.toString() ?? '',
      orderId: json['orderId']?.toString() ?? '',
      invoiceNumber: json['invoiceNumber']?.toString() ?? '',
      vendorId: json['vendorId']?.toString() ?? '',
      vendorName: json['vendorName']?.toString() ?? '',
      vendorPhone: json['vendorPhone']?.toString() ?? '',
      vendorGst: json['vendorGst']?.toString() ?? '',
      vendorAddress: json['vendorAddress']?.toString() ?? '',
      products: prod,
      purchaseDate: (json['purchaseDate'] is Timestamp)
          ? (json['purchaseDate'] as Timestamp).toDate()
          : DateTime.now(),
      orderDate: (json['orderDate'] is Timestamp)
          ? (json['orderDate'] as Timestamp).toDate()
          : DateTime.now(),
      totalAmount: double.tryParse(json['totalAmount'].toString()) ?? 0,
      totalGst: double.tryParse(json['totalGst'].toString()) ?? 0,
      grandTotal: double.tryParse(json['grandTotal'].toString()) ?? 0,
      paidAmount: double.tryParse(json['paidAmount'].toString()) ?? 0,
      remainingAmount: double.tryParse(json['remainingAmount'].toString()) ?? 0,
      paymentStatus: json['paymentStatus']?.toString() ?? 'pending',
      paymentMethod: json['paymentMethod']?.toString() ?? 'cash',
      notes: json['notes']?.toString() ?? '',
      receivedById: json['receivedById']?.toString() ?? '',
      receivedByName: json['receivedByName']?.toString() ?? '',
      receivedByPhone: json['receivedByPhone']?.toString() ?? '',
      isReceived: json['isReceived'] as bool? ?? false,
    );
  }

  // Helper method to create from OrderModel
  factory PurchaseModel.fromOrder({
    required String purchaseId,
    required String orderId,
    required String invoiceNumber,
    required String vendorId,
    required String vendorName,
    required String vendorPhone,
    required String vendorGst,
    required String vendorAddress,
    required List<Map<String, String>> products,
    required DateTime orderDate,
    required double totalAmount,
    required double totalGst,
    required double grandTotal,
    required double paidAmount,
    required String paymentMethod,
    required String notes,
    required String receivedById,
    required String receivedByName,
    required String receivedByPhone,
  }) {
    return PurchaseModel(
      id: purchaseId,
      orderId: orderId,
      invoiceNumber: invoiceNumber,
      vendorId: vendorId,
      vendorName: vendorName,
      vendorPhone: vendorPhone,
      vendorGst: vendorGst,
      vendorAddress: vendorAddress,
      products: products,
      purchaseDate: DateTime.now(),
      orderDate: orderDate,
      totalAmount: totalAmount,
      totalGst: totalGst,
      grandTotal: grandTotal,
      paidAmount: paidAmount,
      remainingAmount: grandTotal - paidAmount,
      paymentStatus: paidAmount >= grandTotal
          ? 'paid'
          : paidAmount > 0
              ? 'partial'
              : 'pending',
      paymentMethod: paymentMethod,
      notes: notes,
      receivedById: receivedById,
      receivedByName: receivedByName,
      receivedByPhone: receivedByPhone,
      isReceived: true,
    );
  }
}