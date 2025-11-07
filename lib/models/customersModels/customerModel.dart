import 'package:cloud_firestore/cloud_firestore.dart';

class Customer {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String city;
  final String roadName;
  final String district;
  final String state;
  final String pinCode;
  final String? gstNo;

  // NEW FIELDS
  final Timestamp? createdAt;
  final String? addedById;
  final String? addedByName;
  final String? addedByPhone;

  Customer({
    String? id,
    required this.name,
    required this.phone,
    required this.email,
    required this.city,
    required this.roadName,
    required this.district,
    required this.state,
    required this.pinCode,
    this.gstNo,
    required this.createdAt,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  // Backward compatibility for old `address` field
  factory Customer.fromOldAddress({
    String? id,
    required String name,
    required String phone,
    required String email,
    required String address,
    String? gstNo,
    Timestamp? createdAt,
    String? addedById,
    String? addedByName,
    String? addedByPhone,
  }) {
    final parts = address.split(',').map((s) => s.trim()).toList();
    return Customer(
      id: id,
      name: name,
      phone: phone,
      email: email,
      city: parts.isNotEmpty ? parts[0] : address,
      roadName: parts.length > 1 ? parts[1] : '',
      district: parts.length > 2 ? parts[2] : '',
      state: parts.length > 3 ? parts[3] : '',
      pinCode: parts.length > 4 ? parts[4] : '',
      gstNo: gstNo,
      createdAt: createdAt,
      addedById: addedById,
      addedByName: addedByName,
      addedByPhone: addedByPhone,
    );
  }

  String get fullAddress =>
      [roadName, district, city, state, pinCode]
          .where((e) => e.isNotEmpty)
          .join(', ');

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'email': email,
        'city': city,
        'roadName': roadName,
        'district': district,
        'state': state,
        'pinCode': pinCode,
        'gstNo': gstNo,
        'createdAt': createdAt ?? FieldValue.serverTimestamp(),
        'addedById': addedById,
        'addedByName': addedByName,
        'addedByPhone': addedByPhone,
      };

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['documentID'] ?? json['id'],
      name: json['name'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      city: json['city'] ?? '',
      roadName: json['roadName'] ?? '',
      district: json['district'] ?? '',
      state: json['state'] ?? '',
      pinCode: json['pinCode'] ?? '',
      gstNo: json['gstNo'],
      createdAt: json['createdAt'],
      addedById: json['addedById'],
      addedByName: json['addedByName'],
      addedByPhone: json['addedByPhone'],
    );
  }

  factory Customer.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    if (data.containsKey('address')) {
      return Customer.fromOldAddress(
        id: doc.id,
        name: data['name'] ?? '',
        phone: data['phone'] ?? '',
        email: data['email'] ?? '',
        address: data['address'] ?? '',
        gstNo: data['gstNo'],
        createdAt: data['createdAt'],
        addedById: data['addedById'],
        addedByName: data['addedByName'],
        addedByPhone: data['addedByPhone'],
      );
    }

    return Customer.fromJson({...data, 'documentID': doc.id});
  }
}

extension StringListExtension on List<String> {
  String? get firstOrNull => isNotEmpty ? first : null;
}