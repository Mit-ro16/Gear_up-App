import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';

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
}
