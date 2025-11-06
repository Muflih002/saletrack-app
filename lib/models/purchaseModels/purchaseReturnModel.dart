import 'package:cloud_firestore/cloud_firestore.dart';

class PurchaseReturnModel {
  final String id;
  final String purchaseId;          // Reference to PurchaseModel.id
  final String orderId;             // Reference to OrderModel.id
  final String invoiceNumber;       // From purchase
  final String returnInvoiceNumber; // New return invoice
  final String vendorId;
  final String vendorName;
  final String vendorPhone;
  final String vendorGst;
  final String vendorAddress;
  final List<Map<String, String>> returnedProducts; // Products being returned
  final DateTime returnDate;
  final DateTime originalPurchaseDate;
  final double returnAmount;        // Total amount being returned
  final double returnGst;
  final double totalReturnAmount;   // Return amount + GST
  final double refundAmount;        // Amount to be refunded
  final String refundStatus;        // 'pending', 'partial', 'completed'
  final String refundMethod;        // 'cash', 'card', 'upi', 'bank_transfer'
  final String returnReason;
  final String notes;
  final String processedById;
  final String processedByName;
  final String processedByPhone;
  final bool isStockReturned;       // Stock added back to inventory

  PurchaseReturnModel({
    required this.id,
    required this.purchaseId,
    required this.orderId,
    required this.invoiceNumber,
    required this.returnInvoiceNumber,
    required this.vendorId,
    required this.vendorName,
    required this.vendorPhone,
    required this.vendorGst,
    required this.vendorAddress,
    required this.returnedProducts,
    required this.returnDate,
    required this.originalPurchaseDate,
    required this.returnAmount,
    required this.returnGst,
    required this.totalReturnAmount,
    required this.refundAmount,
    required this.refundStatus,
    required this.refundMethod,
    required this.returnReason,
    required this.notes,
    required this.processedById,
    required this.processedByName,
    required this.processedByPhone,
    required this.isStockReturned,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'purchaseId': purchaseId,
        'orderId': orderId,
        'invoiceNumber': invoiceNumber,
        'returnInvoiceNumber': returnInvoiceNumber,
        'vendorId': vendorId,
        'vendorName': vendorName,
        'vendorPhone': vendorPhone,
        'vendorGst': vendorGst,
        'vendorAddress': vendorAddress,
        'returnedProducts': returnedProducts,
        'returnDate': Timestamp.fromDate(returnDate),
        'originalPurchaseDate': Timestamp.fromDate(originalPurchaseDate),
        'returnAmount': returnAmount,
        'returnGst': returnGst,
        'totalReturnAmount': totalReturnAmount,
        'refundAmount': refundAmount,
        'refundStatus': refundStatus,
        'refundMethod': refundMethod,
        'returnReason': returnReason,
        'notes': notes,
        'processedById': processedById,
        'processedByName': processedByName,
        'processedByPhone': processedByPhone,
        'isStockReturned': isStockReturned,
      };

  factory PurchaseReturnModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['returnedProducts'] ?? [];
    final List<Map<String, String>> prod = raw
        .map((e) => Map<String, String>.from(e as Map))
        .toList();

    return PurchaseReturnModel(
      id: json['id']?.toString() ?? '',
      purchaseId: json['purchaseId']?.toString() ?? '',
      orderId: json['orderId']?.toString() ?? '',
      invoiceNumber: json['invoiceNumber']?.toString() ?? '',
      returnInvoiceNumber: json['returnInvoiceNumber']?.toString() ?? '',
      vendorId: json['vendorId']?.toString() ?? '',
      vendorName: json['vendorName']?.toString() ?? '',
      vendorPhone: json['vendorPhone']?.toString() ?? '',
      vendorGst: json['vendorGst']?.toString() ?? '',
      vendorAddress: json['vendorAddress']?.toString() ?? '',
      returnedProducts: prod,
      returnDate: (json['returnDate'] is Timestamp)
          ? (json['returnDate'] as Timestamp).toDate()
          : DateTime.now(),
      originalPurchaseDate: (json['originalPurchaseDate'] is Timestamp)
          ? (json['originalPurchaseDate'] as Timestamp).toDate()
          : DateTime.now(),
      returnAmount: double.tryParse(json['returnAmount'].toString()) ?? 0,
      returnGst: double.tryParse(json['returnGst'].toString()) ?? 0,
      totalReturnAmount: double.tryParse(json['totalReturnAmount'].toString()) ?? 0,
      refundAmount: double.tryParse(json['refundAmount'].toString()) ?? 0,
      refundStatus: json['refundStatus']?.toString() ?? 'pending',
      refundMethod: json['refundMethod']?.toString() ?? 'cash',
      returnReason: json['returnReason']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      processedById: json['processedById']?.toString() ?? '',
      processedByName: json['processedByName']?.toString() ?? '',
      processedByPhone: json['processedByPhone']?.toString() ?? '',
      isStockReturned: json['isStockReturned'] as bool? ?? false,
    );
  }
}