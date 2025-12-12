import 'package:dio/dio.dart';

class ProfileRemoteDatasource {
  final Dio dio;
  ProfileRemoteDatasource(this.dio);

  Future<String> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required String imageUrl,
    required String address,
    required String password,
  }) async {
    final response = await dio.post(
      "/api/users/profile/update/$id",
      data: {
        "id": id,
        "fullName": fullName,
        "email": email,
        "profileImageURL": imageUrl,
        "address": address,
        "password": password,
      },
    );

    return response.data["message"] ?? "Profile updated successfully";
  }
}
