import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';

abstract class ProfileRepository {
  Future<Either<Failure, String>> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required File profileImage,
    required String address,
    required String password,
  });
}
