import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';
class DeleteStaffUsecase {
  DeleteStaffUsecase(this.repo);
  final StaffRepository repo;

  Future<Either<Failure, String>> call(String id) {
    return repo.deleteStaff(id);
  }
}
