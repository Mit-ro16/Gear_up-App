import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/local/shared_prefrences/shared_prefrences.dart';

class AuthRemoteDataSource {

  AuthRemoteDataSource(this.dioClient);
  final DioClient dioClient;

  Future<Either<Failure, dynamic>> signIn(
      String email, String password) async {
    final data = {
      "email": email,
      "password": password,
    };

    return await dioClient.postRequest(ApiConstants.signin, data: data);
  }

  Future<Either<Failure, dynamic>> signUp({
    required String fullName,
    required String email,
    required String password,
    required String confirmPassword,
    required String businessName,
    required String registrationNumber,
    required String city,
    required String address,
  }) async {
    final data = {
      "fullName": fullName,
      "email": email,
      "businessName": businessName,
      "registrationNumber": registrationNumber,
      "city": city,
      "address": address,
      "password": password,
      "confirmPassword": confirmPassword,  
    };

    return await dioClient.postRequest(ApiConstants.signup, data: data);
  }

   Future<Either<Failure, String>> logout() async {
  try {
    final refreshToken = await SharedPrefs.getRefreshToken();

    if (refreshToken == null) {
      return Left(Failure(message: "No refresh token found"));
    }

    final result = await dioClient.postRequest(
      ApiConstants.logout,
      data: {
        "refreshToken": refreshToken,  
      },
    );

    return result.fold(
      (failure) => Left(failure),
      (data) {
        final message = data["message"] ?? "Logout successful";
        return Right(message);
      },
    );
  } catch (e) {
    return Left(Failure(message: e.toString()));
  }
}


}
