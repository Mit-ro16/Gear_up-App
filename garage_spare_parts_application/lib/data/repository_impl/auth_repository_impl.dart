import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/auth_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/sign_in_response_model.dart';
import 'package:garage_spare_parts_application/data/model/sign_up_response_model.dart';
import 'package:garage_spare_parts_application/domain/entity/sigin_up_entity.dart';
import 'package:garage_spare_parts_application/domain/entity/sign_in_entity.dart';
import 'package:garage_spare_parts_application/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this.remote);
  final AuthRemoteDataSource remote;
  @override
  Future<Either<Failure, SigninEntity>> signIn(
    String email,
    String password,
  ) async {
    final result = await remote.signIn(email, password);

    return result.map((data) {
      if (data is String) {
        return SigninEntity(
          message: data,
          email: "",
          role: "",
          accessToken: "",
          refreshToken: "",
        );
      }

      final model = SigninResponseModel.fromJson(data);

      return SigninEntity(
        email: model.email,
        role: model.role,
        message: model.message,
        accessToken: model.accessToken,
        refreshToken: model.refreshToken,
      );
    });
  }

  @override
  Future<Either<Failure, SignupEntity>> signUp(
    String fullName,
    String email,
    String businessName,
    String registrationNumber,
    String city,
    String address,
    String password,
    String confirmPassword,
  ) async {
    final result = await remote.signUp(
      fullName: fullName,
      email: email,
      password: password,
      confirmPassword: confirmPassword,
      businessName: businessName,
      registrationNumber: registrationNumber,
      city: city,
      address: address,
    );

    return result.map((data) {
      if (data is String) {
        return SignupEntity(
          fullName: "",
          email: "",
          businessName: "",
          registrationNumber: "",
          city: "",
          address: "",
        );
      }

      final model = SignupResponseModel.fromJson(data);

      return SignupEntity(
        fullName: model.fullName,
        email: model.email,
        businessName: model.businessName,
        registrationNumber: model.registrationNumber,
        city: model.city,
        address: model.address,
      );
    });
  }

  @override
Future<Either<Failure, String>> logout() async {
  try {
    final result = await remote.logout();

    return result.fold(
      (failure) => Left(failure),
      (message) => Right(message),
    );
  } catch (e) {
    return Left(Failure(message: e.toString()));
  }
}

}
