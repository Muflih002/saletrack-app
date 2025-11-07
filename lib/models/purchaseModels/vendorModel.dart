import 'package:cloud_firestore/cloud_firestore.dart';

class Vendor {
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
  final String addedById;
  final String addedByCompanyId;
  final String addedByCompanyName;
  final String addedByName;   
  final String addedByPhone;
  final Timestamp editedAt;
  final String editedById;
  final String editedByName; 
  final String editedByPhone; 
  final Timestamp createdAt;

  Vendor({
    String? id,
    required this.name,
    required this.phone,
    required this.email,
    required this.city,
    required this.roadName,
    required this.district,
    required this.state,
    required this.pinCode,
    required this.addedById,
    required this.addedByCompanyId,
    required this.addedByCompanyName,
    required this.addedByName,
    required this.addedByPhone,
    required this.editedAt,
    required this.editedById,
    required this.editedByName,
    required this.editedByPhone,


    this.gstNo,
    required this.createdAt
  }) : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  // Backward compatibility - convert old address to new format
  factory Vendor.fromOldAddress({
    String? id,
    required String name,
    required String phone,
    required String email,
    required String address,
    String? gstNo,
    required String addedById,
    required String addedByCompanyId,
    required String addedByCompanyName,
    required String addedByName,
    required String addedByPhone,
    required Timestamp editedAt,
    required String editedById,
    required String editedByName,
    required String editedByPhone,
    required Timestamp createdAt,
  }) {
    // For backward compatibility, split address or use defaults
    return Vendor(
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
      addedById: addedById,
      addedByCompanyId: addedByCompanyId,
      addedByCompanyName: addedByCompanyName,
      addedByName: addedByName,
      addedByPhone: addedByPhone,
      editedAt: editedAt,
      editedById: editedById,
      editedByName: editedByName,
      editedByPhone: editedByPhone,
      createdAt: Timestamp.now()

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
        'addedById': addedById,
        'addedByCompanyId': addedByCompanyId,
        'addedByCompanyName': addedByCompanyName,
        'addedByName': addedByName,
        'addedByPhone': addedByPhone,
        'editedAt':Timestamp.now(),
        'editedById': addedById,
        'editedByName': addedByName,
        'editedByPhone': addedByPhone,
        'createdAt': createdAt,

      };

  factory Vendor.fromJson(Map<String, dynamic> json) => Vendor(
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
        addedById: json['addedById'] ?? '',
        addedByCompanyId: json['addedByCompanyId'] ?? '',
        addedByCompanyName: json['addedByCompanyName'] ?? '',
        addedByName: json['addedByName'] ?? '',
        addedByPhone: json['addedByPhone'] ?? '',
        editedAt: json['editedAt'] ?? Timestamp.now(),
        editedById: json['editedById'] ?? '',
        editedByName: json['editedByName'] ?? '',
        editedByPhone: json['editedByPhone'] ?? '',
        createdAt: json['createdAt'] ?? Timestamp.now(),

      );

  factory Vendor.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    
    // Check if old format (has 'address' field)
    if (data.containsKey('address')) {
      return Vendor.fromOldAddress(
        id: doc.id,
        name: data['name'] ?? '',
        phone: data['phone'] ?? '',
        email: data['email'] ?? '',
        address: data['address'] ?? '',
        gstNo: data['gstNo'],
        addedById: data['addedById'] ?? '',
        addedByCompanyId: data['addedByCompanyId'] ?? '',
        addedByCompanyName: data['addedByCompanyName'] ?? '',
        addedByName: data['addedByName'] ?? '',
        addedByPhone: data['addedByPhone'] ?? '',
        editedAt: data['editedAt'] ?? Timestamp.now(),
        editedById: data['editedById'] ?? '',
        editedByName: data['editedByName'] ?? '',
        editedByPhone: data['editedByPhone'] ?? '',
        createdAt: data['createdAt'] ?? Timestamp.now(),

      );
    }
    
    return Vendor.fromJson({...data, 'documentID': doc.id});
  }
}

extension StringListExtension on List<String> {
  String? get firstOrNull => isNotEmpty ? first : null;
}