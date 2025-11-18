class StaffModel {
  final int id;
  final String fullName;
  final String email;
  final String userCity;
  final String userAddress;
  final String assignedFactory;
  final String assignedBay;
  final String profileImageURL;
  final String role;

  StaffModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.userCity,
    required this.userAddress,
    required this.assignedFactory,
    required this.assignedBay,
    required this.profileImageURL,
    required this.role,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) {
    return StaffModel(
      id: json["id"] ?? 0,
      fullName: json["fullName"] ?? "",
      email: json["email"] ?? "",
      userCity: json["userCity"] ?? "",
      userAddress: json["userAddress"] ?? "",
      assignedFactory: json["assignedFactory"] ?? "",
      assignedBay: json["assignedBay"] ?? "",
      profileImageURL: json["profileImageURL"] ?? "",
      role: json["role"] ?? "",
    );
  }
}
