import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/data/model/user_model.dart';

class UserRemoteDataSource {

  UserRemoteDataSource(this.dioClient);
  final DioClient dioClient;

  Future<UserModel> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required String password,
    required String address,
    required String profileImageURL,
  }) async {
    final result = await dioClient.putRequest(
     ApiConstants.updateProfile,
      data: {
        "fullName": fullName,
        "email": email,
        "password": password,
        "address": address,
        "profileImageURL": profileImageURL,
      },
    );

    return result.fold(
      (failure) => throw Exception(failure.message),
      (data) => UserModel.fromJson(data),
    );
  }
}
