class UserModel {
  final int id;
  final String fullName;
  final String email;
  final String password;
  final String address;
  final String profileImageURL;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.password,
    required this.address,
    required this.profileImageURL,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] is String
          ? int.tryParse(json['_id']) ?? 0
          : json['_id'] ?? json['id'] ?? 0,
      fullName: json['fullName'] ?? "",
      email: json['email'] ?? "",
      password: json['password'] ?? "",
      address: json['address'] ?? "",
      profileImageURL: json['profileImageURL'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "password": password,
      "address": address,
      "profileImageURL": profileImageURL,
    };
  }
}
