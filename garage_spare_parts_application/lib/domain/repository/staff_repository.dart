import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/staff_model.dart';

abstract class StaffRepository {
  Future<Either<Failure, List<StaffModel>>> getAllStaff(String role);
  Future<Either<Failure, List<StaffModel>>> searchStaff(String query);
  Future<Either<Failure, String>> deleteStaff(String id);
  Future<Either<Failure, String>> updateStaff(String id, Map<String, dynamic> body);

  
  Future<Either<Failure, String>> addStaff(Map<String, dynamic> body);
}
