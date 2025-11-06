import 'package:cloud_firestore/cloud_firestore.dart';

class SaleReturnModel {
  final String id;
  final String saleId;          // Reference to PurchaseModel.id
  final String orderId;             // Reference to OrderModel.id
  final String invoiceNumber;       // From purchase
  final String returnInvoiceNumber; // New return invoice
  final String customerId;
  final String customerName;
  final String customerPhone;
  final String customerGst;
  final String customerAddress;
  final List<Map<String, String>> returnedProducts; // Products being returned
  final DateTime returnDate;
  final DateTime originalSaleDate;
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

  SaleReturnModel({
    required this.id,
    required this.saleId,
    required this.orderId,
    required this.invoiceNumber,
    required this.returnInvoiceNumber,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerGst,
    required this.customerAddress,
    required this.returnedProducts,
    required this.returnDate,
    required this.originalSaleDate,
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
        'saleId': saleId,
        'orderId': orderId,
        'invoiceNumber': invoiceNumber,
        'returnInvoiceNumber': returnInvoiceNumber,
        'customerId': customerId,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'customerGst': customerGst,
        'customerAddress': customerAddress,
        'returnedProducts': returnedProducts,
        'returnDate': Timestamp.fromDate(returnDate),
        'originalSaleDate': Timestamp.fromDate(originalSaleDate),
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

  factory SaleReturnModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['returnedProducts'] ?? [];
    final List<Map<String, String>> prod = raw
        .map((e) => Map<String, String>.from(e as Map))
        .toList();

    return SaleReturnModel(
      id: json['id']?.toString() ?? '',
      saleId: json['saleId']?.toString() ?? '',
      orderId: json['orderId']?.toString() ?? '',
      invoiceNumber: json['invoiceNumber']?.toString() ?? '',
      returnInvoiceNumber: json['returnInvoiceNumber']?.toString() ?? '',
      customerId: json['customerId']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      customerPhone: json['customerPhone']?.toString() ?? '',
      customerGst: json['customerGst']?.toString() ?? '',
      customerAddress: json['customerAddress']?.toString() ?? '',
      returnedProducts: prod,
      returnDate: (json['returnDate'] is Timestamp)
          ? (json['returnDate'] as Timestamp).toDate()
          : DateTime.now(),
      originalSaleDate: (json['originalSaleDate'] is Timestamp)
          ? (json['originalSaleDate'] as Timestamp).toDate()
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