import 'dart:ffi';

class UserEntity {
  final Long id;
  final String fullName;
  final String email;
  final String password;
  final String address;
  final String profileImageURL;

  UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.password,
    required this.address,
    required this.profileImageURL,
  });
}
