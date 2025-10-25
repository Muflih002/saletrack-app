class UserModel {
  final String phoneNumber;
  final String password;
  final String name;

  UserModel({
    required this.phoneNumber,
    required this.password,
    required this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'password': password,
      'name': name,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      phoneNumber: json['phoneNumber'] ?? '',
      password: json['password'] ?? '',
      name: json['name'] ?? '',
    );
  }
}