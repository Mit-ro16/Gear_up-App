import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/auth_repository.dart';

class SignupUsecase {
  final AuthRepository repository;
  SignupUsecase(this.repository);

  Future<Either<Failure, dynamic>> call(
    String fullName,
    String email,
    String businessName,
    String businessRegistrationNumber,
    String city,
    String address,
    String password,
    String confirmPassword,
  ) {
    return repository.signUp(
      fullName,
      email,
      businessName,
      businessRegistrationNumber,
      city,
      address,
      password,
      confirmPassword,
    );
  }
}
