import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String vendorId;          // <-- reference to Vendor.id
  final String vendorName;
  final String vendorPhone;
  final String vendorGst;
  final String vendorRoad;
  final String vendorCity;
  final String vendorDistrict;
  final String vendorState;
  final String vendorPin;
  final List<Map<String, String>> products;
  final DateTime orderDate;
  final double totalAmount;       // without GST
  final double totalGst;
  final double grandTotal;        // total + gst
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String invoiceNumber;
  final String orderLocation;
  final bool isPurchased;

  OrderModel({
    required this.id,
    required this.vendorId,
    required this.vendorName,
    required this.vendorPhone,
    required this.vendorGst,
    required this.vendorRoad,
    required this.vendorCity,
    required this.vendorDistrict,
    required this.vendorState,
    required this.vendorPin,
    required this.products,
    required this.orderDate,
    required this.totalAmount,
    required this.totalGst,
    required this.grandTotal,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.invoiceNumber,
    required this.orderLocation,
    required this.isPurchased,

  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'vendorId': vendorId,
        'vendorName': vendorName,
        'vendorPhone': vendorPhone,
        'vendorGst': vendorGst,
        'vendorRoad': vendorRoad,
        'vendorCity': vendorCity,
        'vendorDistrict': vendorDistrict,
        'vendorState': vendorState,
        'vendorPin': vendorPin,
        'products': products,
        'orderDate': Timestamp.fromDate(orderDate),
        'totalAmount': totalAmount,
        'totalGst': totalGst,
        'grandTotal': grandTotal,
        'addedById': addedById,
        'addedByName': addedByName,
        'addedByPhone': addedByPhone,
        'invoiceNumber': invoiceNumber,
        'orderLocation': orderLocation,
        'isPurchased':false,
      };

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['products'] ?? [];
    final List<Map<String, String>> prod = raw
        .map((e) => Map<String, String>.from(e as Map))
        .toList();

    return OrderModel(
      id: json['id']?.toString() ?? '',
      vendorId: json['vendorId']?.toString() ?? '',
      vendorName: json['vendorName']?.toString() ?? '',
      vendorPhone: json['vendorPhone']?.toString() ?? '',
      vendorGst: json['vendorGst']?.toString() ?? '',
      vendorRoad: json['vendorRoad']?.toString() ?? '',
      vendorCity: json['vendorCity']?.toString() ?? '',
      vendorDistrict: json['vendorDistrict']?.toString() ?? '',
      vendorState: json['vendorState']?.toString() ?? '',
      vendorPin: json['vendorPin']?.toString() ?? '',
      products: prod,
      orderDate: (json['orderDate'] is Timestamp)
          ? (json['orderDate'] as Timestamp).toDate()
          : DateTime.now(),
      totalAmount: double.tryParse(json['totalAmount'].toString()) ?? 0,
      totalGst: double.tryParse(json['totalGst'].toString()) ?? 0,
      grandTotal: double.tryParse(json['grandTotal'].toString()) ?? 0,
      addedById: json['addedById']?.toString() ?? '',
      addedByName: json['addedByName']?.toString() ?? '',
      addedByPhone: json['addedByPhone']?.toString() ?? '',
      invoiceNumber: json['invoiceNumber']?.toString() ?? '',
      orderLocation: json['orderLocation']?.toString() ?? '',
      isPurchased: json['isPurchased']as bool? ?? false,
    );
  }
}