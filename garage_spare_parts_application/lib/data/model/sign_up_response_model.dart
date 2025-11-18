import 'package:garage_spare_parts_application/domain/entity/sigin_up_entity.dart';

class SignupResponseModel extends SignupEntity {
  SignupResponseModel({
    required String fullName,
    required String email,
    required String businessName,
    required String registrationNumber,
    required String city,
    required String address,
  }) : super(
          fullName: fullName,
          email: email,
          businessName: businessName,
          registrationNumber: registrationNumber,
          city: city,
          address: address,
        );

  factory SignupResponseModel.fromJson(Map<String, dynamic> json) {
    return SignupResponseModel(
      fullName: json["fullName"] ?? "",
      email: json["email"] ?? "",
      businessName: json["businessName"] ?? "",
      registrationNumber: json["registrationNumber"] ?? "",
      city: json["city"] ?? "",
      address: json["address"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "fullName": fullName,
      "email": email,
      "businessName": businessName,
      "registrationNumber": registrationNumber,
      "city": city,
      "address": address,
    };
  }
}
