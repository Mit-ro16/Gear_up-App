import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/auth_repository.dart';

class SigninUsecase {
  final AuthRepository repository;
  SigninUsecase(this.repository);

  Future<Either<Failure, dynamic>> call(String email, String password) {
    return repository.signIn(email, password);
  }
}
