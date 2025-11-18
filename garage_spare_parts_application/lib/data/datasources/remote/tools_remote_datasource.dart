import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/tools_model.dart';

abstract class ToolRemoteDataSource {
  Future<Either<Failure, List<ToolModel>>> getAllTools();
  Future<Either<Failure, String>> deleteTool();
  Future<Either<Failure, String>> updateTool(Map<String, dynamic> body);
  Future<Either<Failure, List<ToolModel>>> searchTools(String query, int factoryId);
  Future<Either<Failure, String>> addTool(Map<String, dynamic> body);
}

class ToolRemoteDataSourceImpl implements ToolRemoteDataSource {

  ToolRemoteDataSourceImpl(this.dioClient);
  final DioClient dioClient;


  @override
  Future<Either<Failure, List<ToolModel>>> getAllTools() async {
    final response = await dioClient.getRequest(
     ApiConstants.getAllTools,
      query: {},
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is List) {
        return Right(
          data.map((e) => ToolModel.fromJson(Map<String, dynamic>.from(e))).toList(),
        );
      }

      if (data is Map && data["content"] is List) {
        return Right(
          (data["content"] as List)
              .map((e) => ToolModel.fromJson(Map<String, dynamic>.from(e)))
              .toList(),
        );
      }

      return const Right([]);
    });
  }

 
  @override
  Future<Either<Failure, String>> deleteTool() async {
    final result = await dioClient.deleteRequest(ApiConstants.deleteTools);

    return result.fold(
      (failure) => Left(failure),
      (data) {
        if (data is Map && data["message"] != null) {
          return Right(data["message"]);
        }
        if (data is String) return Right(data);

        return const Right("Tool deleted");
      },
    );
  }

  
  @override
  Future<Either<Failure, String>> updateTool(Map<String, dynamic> body) async {
   

    final response = await dioClient.putRequest(
     ApiConstants.updateTools,
      data: body,
    );

    return response.fold(
      (failure) => Left(failure),
      (data) => Right(data["message"] ?? "Tool updated"),
    );
  }

  
  @override
  Future<Either<Failure, List<ToolModel>>> searchTools(
    String query,
    int factoryId,
  ) async {
    final response = await dioClient.getRequest(
      ApiConstants.searchTools,
      query: {
        "name": query,
        "factoryId": factoryId,
      },
    );

    return response.fold((failure) => Left(failure), (data) {
      if (data is List) {
        return Right(
          data.map((e) => ToolModel.fromJson(Map<String, dynamic>.from(e))).toList(),
        );
      }

      return const Right([]);
    });
  }

  
  @override
  Future<Either<Failure, String>> addTool(Map<String, dynamic> body) async {
    final response = await dioClient.postRequest(
      ApiConstants.addTools,
      data: body,
    );

    return response.fold(
      (failure) => Left(failure),
      (data) => Right(data["message"] ?? "Tool added"),
    );
  }
}
