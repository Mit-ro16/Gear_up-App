import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/staff_model.dart';

abstract class StaffRemoteDataSource {
  Future<Either<Failure, List<StaffModel>>> getAllStaff(String role);
  Future<Either<Failure, List<StaffModel>>> searchStaff(String query);
  Future<Either<Failure, String>> deleteStaff(String id);
  Future<Either<Failure, String>> updateStaff(String id, Map<String, dynamic> body);

  
  Future<Either<Failure, String>> addStaff(Map<String, dynamic> body);
}

class StaffRemoteDataSourceImpl implements StaffRemoteDataSource {
  StaffRemoteDataSourceImpl(this.dioClient);
  final DioClient dioClient;

  @override
  Future<Either<Failure, List<StaffModel>>> getAllStaff(String role) async {
    final response = await dioClient.getRequest(
      ApiConstants.getAllStaff,
      query: {"role": role},
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is List) {
        return Right(
          data.map((e) => StaffModel.fromJson(Map<String, dynamic>.from(e))).toList(),
        );
      }
      return const Right([]);
    });
  }

  @override
  Future<Either<Failure, List<StaffModel>>> searchStaff(String query) async {
    final response = await dioClient.getRequest(
      ApiConstants.searchStaff,
      query: {"name": query},
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is List) {
        return Right(
          data.map((e) => StaffModel.fromJson(Map<String, dynamic>.from(e))).toList(),
        );
      }
      if (data is Map) {
        return Right([
          StaffModel.fromJson(Map<String, dynamic>.from(data))
        ]);
      }
      return const Right([]);
    });
  }

  @override
  Future<Either<Failure, String>> deleteStaff(String id) async {
    final response = await dioClient.deleteRequest(ApiConstants.deleteStaff);
    return response.fold((failure) => Left(failure), (data) {
      if (data is Map && data["message"] != null) return Right(data["message"]);
      if (data is String) return Right(data);
      return const Right("Deleted successfully");
    });
  }

  @override
  Future<Either<Failure, String>> updateStaff(String id, Map<String, dynamic> body) async {
    final response = await dioClient.putRequest(ApiConstants.updateStaff, data: body);
    return response.fold(
      (failure) => Left(failure),
      (data) => Right(data["message"] ?? "Updated successfully"),
    );
  }


  @override
  Future<Either<Failure, String>> addStaff(Map<String, dynamic> body) async {
    final response = await dioClient.postRequest(ApiConstants.addStaff, data: body);

    return response.fold(
      (failure) => Left(failure),
      (data) => Right(data["message"] ?? "Staff added successfully"),
    );
  }
}
