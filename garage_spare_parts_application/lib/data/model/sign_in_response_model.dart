import 'package:garage_spare_parts_application/domain/entity/sign_in_entity.dart';

class SigninResponseModel extends SigninEntity {
  SigninResponseModel({
    required String email,
    required String role,
    required String message,
    required String accessToken,
    required String refreshToken,
  }) : super(
          email: email,
          role: role,
          message: message,
          accessToken: accessToken,
          refreshToken: refreshToken,
        );

  factory SigninResponseModel.fromJson(Map<String, dynamic> json) {
    return SigninResponseModel(
      email: json["email"] ?? "",
      role: json["role"] ?? "",
      message: json["message"] ?? "",
      accessToken: json["accessToken"] ?? "",
      refreshToken: json["refreshToken"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "role": role,
      "message": message,
      "accessToken": accessToken,
      "refreshToken": refreshToken,
    };
  }
}
