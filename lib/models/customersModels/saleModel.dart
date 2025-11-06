import 'package:cloud_firestore/cloud_firestore.dart';

class SaleModel {
  final String id;
  final String orderId;              // Reference to OrderModel.id
  final String invoiceNumber;        // From order
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerGst;
  final String customerAddress;
  final List<Map<String, String>> products;
  final DateTime saleDate;
  final DateTime orderDate;
  final double totalAmount;
  final double totalGst;
  final double grandTotal;
  final double paidAmount;
  final double remainingAmount;
  final String paymentStatus;       // 'paid', 'partial', 'pending'
  final String paymentMethod;       // 'cash', 'card', 'upi', 'bank_transfer'
  final String notes;
  final String saleById;
  final String saleByName;
  final String saleByPhone;
  final bool isReceived;            // Stock received or not

  SaleModel({
    required this.id,
    required this.orderId,
    required this.invoiceNumber,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerGst,
    required this.customerAddress,
    required this.products,
    required this.saleDate,
    required this.orderDate,
    required this.totalAmount,
    required this.totalGst,
    required this.grandTotal,
    required this.paidAmount,
    required this.remainingAmount,
    required this.paymentStatus,
    required this.paymentMethod,
    required this.notes,
    required this.saleById,
    required this.saleByName,
    required this.saleByPhone,
    required this.isReceived,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'orderId': orderId,
        'invoiceNumber': invoiceNumber,
        'customerId': customerId,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'customerGst': customerGst,
        'customerAddress': customerAddress,
        'products': products,
        'saleDate': Timestamp.fromDate(saleDate),
        'orderDate': Timestamp.fromDate(orderDate),
        'totalAmount': totalAmount,
        'totalGst': totalGst,
        'grandTotal': grandTotal,
        'paidAmount': paidAmount,
        'remainingAmount': remainingAmount,
        'paymentStatus': paymentStatus,
        'paymentMethod': paymentMethod,
        'notes': notes,
        'saleById': saleById,
        'saleByName': saleByName,
        'saleByPhone': saleByPhone,
        'isReceived': isReceived,
      };

  factory SaleModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['products'] ?? [];
    final List<Map<String, String>> prod = raw
        .map((e) => Map<String, String>.from(e as Map))
        .toList();

    return SaleModel(
      id: json['id']?.toString() ?? '',
      orderId: json['orderId']?.toString() ?? '',
      invoiceNumber: json['invoiceNumber']?.toString() ?? '',
      customerId: json['customerId']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      customerPhone: json['customerPhone']?.toString() ?? '',
      customerGst: json['customerGst']?.toString() ?? '',
      customerAddress: json['customerAddress']?.toString() ?? '',
      products: prod,
      saleDate: (json['saleDate'] is Timestamp)
          ? (json['saleDate'] as Timestamp).toDate()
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
      saleById: json['saleById']?.toString() ?? '',
      saleByName: json['saleByName']?.toString() ?? '',
      saleByPhone: json['saleByPhone']?.toString() ?? '',
      isReceived: json['isReceived'] as bool? ?? false,
    );
  }

  // Helper method to create from OrderModel
  factory SaleModel.fromOrder({
    required String saleId,
    required String orderId,
    required String invoiceNumber,
    required String customerId,
    required String customerName,
    required String customerPhone,
    required String customerGst,
    required String customerAddress,
    required List<Map<String, String>> products,
    required DateTime orderDate,
    required double totalAmount,
    required double totalGst,
    required double grandTotal,
    required double paidAmount,
    required String paymentMethod,
    required String notes,
    required String saleById,
    required String saleByName,
    required String saleByPhone,
  }) {
    return SaleModel(
      id: saleId,
      orderId: orderId,
      invoiceNumber: invoiceNumber,
      customerId: customerId,
      customerName: customerName,
      customerPhone: customerPhone,
      customerGst: customerGst,
      customerAddress: customerAddress,
      products: products,
      saleDate: DateTime.now(),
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
      saleById: saleById,
      saleByName: saleByName,
      saleByPhone: saleByPhone,
      isReceived: true,
    );
  }
}