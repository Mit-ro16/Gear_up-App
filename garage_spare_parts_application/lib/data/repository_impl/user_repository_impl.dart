import 'package:garage_spare_parts_application/data/datasources/remote/user_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/user_model.dart';
import 'package:garage_spare_parts_application/domain/repository/user_reporitory.dart';

class UserRepositoryImpl implements UserRepository {

  UserRepositoryImpl(this.remoteDataSource);
  final UserRemoteDataSource remoteDataSource;

  @override
  Future<UserModel> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required String password,
    required String address,
    required String profileImageURL,
  }) async {
    return await remoteDataSource.updateProfile(
      id: id,
      fullName: fullName,
      email: email,
      password: password,
      address: address,
      profileImageURL: profileImageURL,
    );
  }
}
