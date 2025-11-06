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
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  // Backward compatibility - convert old address to new format
  factory Customer.fromOldAddress({
    String? id,
    required String name,
    required String phone,
    required String email,
    required String address,
    String? gstNo,
  }) {
    // For backward compatibility, split address or use defaults
    return Customer(
      id: id,
      name: name,
      phone: phone,
      email: email,
      city: address.split(',').firstOrNull?.trim() ?? address,
      roadName: address.split(',').length > 1 ? address.split(',')[1].trim() : '',
      district: '',
      state: '',
      pinCode: '',
      gstNo: gstNo,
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
      };

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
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
      );

  factory Customer.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    
    // Check if old format (has 'address' field)
    if (data.containsKey('address')) {
      return Customer.fromOldAddress(
        id: doc.id,
        name: data['name'] ?? '',
        phone: data['phone'] ?? '',
        email: data['email'] ?? '',
        address: data['address'] ?? '',
        gstNo: data['gstNo'],
      );
    }
    
    return Customer.fromJson({...data, 'documentID': doc.id});
  }
}

extension StringListExtension on List<String> {
  String? get firstOrNull => isNotEmpty ? first : null;
}