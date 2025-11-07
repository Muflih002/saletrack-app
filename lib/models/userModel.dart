// user_model.dart
class UserModel {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String password;
  final String userType; // Owner or Staff
  final String companyId;
  
  final String companyName;
  final String companyPhone;
  final String companyEmail;
  final String companyAddress;


  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.password,
    required this.userType,
    required this.companyId,
    required this.companyName,
    required this.companyPhone,
    required this.companyEmail,
    required this.companyAddress,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phoneNumber': phoneNumber,
        'password': password,
        'userType': userType,
        'companyId': companyId,
        'companyName': companyName,
        'companyPhone': companyPhone, 
        'companyEmail': companyEmail,
        'companyAddress': companyAddress,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'] ?? '',
        name: json['name'] ?? '',
        email: json['email'] ?? '',
        phoneNumber: json['phoneNumber'] ?? '',
        password: json['password'] ?? '',
        userType: json['userType'] ?? 'Owner',
        companyId: json['companyId'] ?? '',
        companyName: json['companyName'],
        companyPhone: json['companyPhone'],
        companyEmail: json['companyEmail'],
        companyAddress: json['companyAddress'],
      );
}