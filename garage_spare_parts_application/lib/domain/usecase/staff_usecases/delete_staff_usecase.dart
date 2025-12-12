import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';

class DeleteStaffUsecase {
  final StaffRepository repo;
  DeleteStaffUsecase(this.repo);

  Future<Either<Failure, String>> call(int id) {
    return repo.deleteStaff(id);
  }
}

