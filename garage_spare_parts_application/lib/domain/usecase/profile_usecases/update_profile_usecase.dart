import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/profile_repository.dart';

class UpdateProfileUsecase {
  final ProfileRepository repository;
  UpdateProfileUsecase(this.repository);

  Future<Either<Failure, String>> call({
    required int id,
    required String fullName,
    required String email,
    required File profileImage,
    required String address,
    required String password,
  }) {
    return repository.updateProfile(
      id: id,
      fullName: fullName,
      email: email,
      profileImage: profileImage,
      address: address,
      password: password,
    );
  }
}
