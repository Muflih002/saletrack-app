// models/order_model.dart
class OrderItem {
  final String productName;
  final int quantity;
  final double rate;
  final double amount; 

  OrderItem({
    required this.productName,
    required this.quantity,
    required this.rate,
    required this.amount,
  });

  Map<String, dynamic> toJson() => {
        'productName': productName,
        'quantity': quantity,
        'rate': rate,
        'amount': amount,
      };
}

class Order {
  final String id;
  final String vendorId;
  final String vendorName;
  final List<OrderItem> items;
  final double totalAmount;
  final DateTime date;

  Order({
    String? id,
    required this.vendorId,
    required this.vendorName,
    required this.items,
    required this.totalAmount,
    DateTime? date,
  })  : id = id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        date = date ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'vendorId': vendorId,
        'vendorName': vendorName,
        'items': items.map((i) => i.toJson()).toList(),
        'totalAmount': totalAmount,
        'date': date.toIso8601String(),
      };
}