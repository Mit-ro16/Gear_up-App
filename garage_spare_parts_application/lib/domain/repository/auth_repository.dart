import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';

abstract class AuthRepository {
  
  Future<Either<Failure, dynamic>> signIn(
    String email,
    String password,
  );

 
  Future<Either<Failure, dynamic>> signUp(
    String fullName,
    String email,
    String businessName,
    String businessRegistrationNumber,
    String city,
    String address,
    String password,
    String confirmPassword,
  );

  
  Future<Either<Failure, String>> logout();

}
