import 'package:garage_spare_parts_application/data/model/user_model.dart';
import 'package:garage_spare_parts_application/domain/repository/user_reporitory.dart';

class UpdateProfileUsecase {
  final UserRepository repository;

  UpdateProfileUsecase(this.repository);

  Future<UserModel> call({
    required int id,
    required String fullName,
    required String email,
    required String password,
    required String address,
    required String profileImageURL,
  }) async {
    return await repository.updateProfile(
      id: id,
      fullName: fullName,
      email: email,
      password: password,
      address: address,
      profileImageURL: profileImageURL,
    );
  }
}
