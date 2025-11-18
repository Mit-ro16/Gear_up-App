import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';

class AddStaffUsecase {

  AddStaffUsecase(this.repository);
  final StaffRepository repository;

  Future<Either<Failure, String>> call({
    // TODO(Mitali): create a model if there are so many parameters.
    required String fullName,
    required String email,
    required String userCity,
    required String userAddress,
    required String assignedFactory,
    required String assignedBay,
    required String profileImageURL,
    required String role,
  }) {
    return repository.addStaff({
      "fullName": fullName,
      "email": email,
      "userCity": userCity,
      "userAddress": userAddress,
      "assignedFactory": assignedFactory,
      "assignedBay": assignedBay,
      "profileImageURL": profileImageURL,
      "role": role,
    });
  }
}
