import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/staff_model.dart';

class StaffRemoteDataSourceImpl {
  StaffRemoteDataSourceImpl(this.dioClient);
  final DioClient dioClient;

  Future<Either<Failure, List<StaffModel>>> getAllStaff(String role) async {
    final response = await dioClient.getRequest(
      ApiConstants.getAllStaff,
      query: {"role": role},
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is List) {
        return Right(
          data
              .map((e) => StaffModel.fromJson(Map<String, dynamic>.from(e)))
              .toList(),
        );
      }
      return const Right([]);
    });
  }

  Future<Either<Failure, List<StaffModel>>> searchStaff(String query) async {
    final response = await dioClient.getRequest(
      ApiConstants.searchStaff,
      query: {"name": query},
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is List) {
        return Right(
          data
              .map((e) => StaffModel.fromJson(Map<String, dynamic>.from(e)))
              .toList(),
        );
      }
      if (data is Map) {
        return Right([StaffModel.fromJson(Map<String, dynamic>.from(data))]);
      }
      return const Right([]);
    });
  }

  
  Future<Either<Failure, String>> deleteStaff(int id) async {
    final response = await dioClient.deleteRequest(
      "${ApiConstants.deleteStaff}/$id",
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is Map && data["message"] != null) return Right(data["message"]);
      if (data is String) return Right(data);
      return const Right("Deleted successfully");
    });
  }

  
  Future<Either<Failure, String>> updateStaff(int id, Map<String, dynamic> body) async {
    final response = await dioClient.putRequest(
      "${ApiConstants.updateStaff}/$id",
      data: body,
    );

    return response.fold(
      (failure) => Left(failure),
      (data) {
        if (data is Map && data["message"] != null) return Right(data["message"]);
        if (data is String) return Right(data);
        return const Right("Updated successfully");
      },
    );
  }

  Future<Either<Failure, String>> addStaff(Map<String, dynamic> body) async {
    final response = await dioClient.postRequest(
      ApiConstants.addStaff,
      data: body,
    );

    return response.fold(
      (failure) => Left(failure),
      (data) {
        if (data is Map && data["message"] != null) return Right(data["message"]);
        if (data is String) return Right(data);
        return const Right("Staff added successfully");
      },
    );
  }
}
