import 'package:garage_spare_parts_application/data/model/user_model.dart';

abstract class UserRepository {
  Future<UserModel> updateProfile({
    required int id,
    required String fullName,
    required String email,
    required String password,
    required String address,
    required String profileImageURL,
  });
}
