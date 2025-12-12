import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/staff_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/staff_model.dart';
import 'package:garage_spare_parts_application/domain/repository/staff_repository.dart';

class StaffRepositoryImpl implements StaffRepository {
  final StaffRemoteDataSourceImpl remote;

  StaffRepositoryImpl(this.remote);

  @override
  Future<Either<Failure, List<StaffModel>>> getAllStaff(String role) {
    return remote.getAllStaff(role);
  }

  @override
  Future<Either<Failure, List<StaffModel>>> searchStaff(String query) {
    return remote.searchStaff(query);
  }

  @override
  Future<Either<Failure, String>> deleteStaff(int id) {
    return remote.deleteStaff(id);
  }

  @override
  Future<Either<Failure, String>> updateStaff(int id, Map<String, dynamic> body) {
    return remote.updateStaff(id, body);
  }

  @override
  Future<Either<Failure, String>> addStaff(Map<String, dynamic> body) {
    return remote.addStaff(body);
  }
}
