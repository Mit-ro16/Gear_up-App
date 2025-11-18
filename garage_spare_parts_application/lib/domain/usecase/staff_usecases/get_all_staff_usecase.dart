import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/staff_model.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';

class GetAllStaffUsecase {
  GetAllStaffUsecase(this.repo);
  final StaffRepository repo;

  Future<Either<Failure, List<StaffModel>>> call(String role) {
    return repo.getAllStaff(role);
  }
}
