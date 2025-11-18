import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';

class UpdateStaffUsecase {
  final StaffRepository repo;
  UpdateStaffUsecase(this.repo);

  Future<Either<Failure, String>> call(String id, Map<String, dynamic> body) {
    return repo.updateStaff(id, body);
  }
}
