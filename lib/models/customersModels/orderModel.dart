import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  final String id;
  final String customerId;          // <-- reference to Customer.id
  final String customerName;
  final String customerPhone;
  final String customerGst;
  final String customerRoad;
  final String customerCity;
  final String customerDistrict;
  final String customerState;
  final String customerPin;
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
  final bool isSaled;

  OrderModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerPhone,
    required this.customerGst,
    required this.customerRoad,
    required this.customerCity,
    required this.customerDistrict,
    required this.customerState,
    required this.customerPin,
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
    required this.isSaled,

  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'customerId': customerId,
        'customerName': customerName,
        'customerPhone': customerPhone,
        'customerGst': customerGst,
        'customerRoad': customerRoad,
        'customerCity': customerCity,
        'customerDistrict': customerDistrict,
        'customerState': customerState,
        'customerPin': customerPin,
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
        'isSaled':false,
      };

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final List<dynamic> raw = json['products'] ?? [];
    final List<Map<String, String>> prod = raw
        .map((e) => Map<String, String>.from(e as Map))
        .toList();

    return OrderModel(
      id: json['id']?.toString() ?? '',
      customerId: json['customerId']?.toString() ?? '',
      customerName: json['customerName']?.toString() ?? '',
      customerPhone: json['customerPhone']?.toString() ?? '',
      customerGst: json['customerGst']?.toString() ?? '',
      customerRoad: json['customerRoad']?.toString() ?? '',
      customerCity: json['customerCity']?.toString() ?? '',
      customerDistrict: json['customerDistrict']?.toString() ?? '',
      customerState: json['customerState']?.toString() ?? '',
      customerPin: json['customerPin']?.toString() ?? '',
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
      isSaled: json['isSaled']as bool? ?? false,
    );
  }
}