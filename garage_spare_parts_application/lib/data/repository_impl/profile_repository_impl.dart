import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/profile_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/upload_image_remote_datasource.dart';
import 'package:garage_spare_parts_application/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDatasource profileDatasource;
  final UploadImageRemoteDatasource uploadDatasource;

  ProfileRepositoryImpl(this.profileDatasource, this.uploadDatasource);

  @override
  Future<Either<Failure, String>> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required File profileImage,
    required String address,
    required String password,
  }) async {
    try {
    
      final imageUrl = await uploadDatasource.uploadProfileImage(profileImage);

     
      final message = await profileDatasource.updateProfile(
        id: id,
        fullName: fullName,
        email: email,
        imageUrl: imageUrl,
        address: address,
        password: password,
      );

      return Right(message);
    } catch (e) {
     return Left(Failure(message: e.toString()));

    }
  }
}
