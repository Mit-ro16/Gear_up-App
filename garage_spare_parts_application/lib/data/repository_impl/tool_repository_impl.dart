import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/tools_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/tools_model.dart';
import 'package:garage_spare_parts_application/domain/repository/tool_repository.dart';

class ToolRepositoryImpl implements ToolRepository {

  ToolRepositoryImpl(this.remote);
  final ToolRemoteDataSource remote;

  @override
  Future<Either<Failure, List<ToolModel>>> getAllTools() {
    return remote.getAllTools();
  }

  @override
  Future<Either<Failure, String>> deleteTool() {
    return remote.deleteTool();
  }

  @override
  Future<Either<Failure, String>> updateTool(Map<String, dynamic> body) {
    return remote.updateTool(body);
  }

  @override
  Future<Either<Failure, List<ToolModel>>> searchTools(String query, int factoryId) {
    return remote.searchTools(query, factoryId);
  }

  @override
  Future<Either<Failure, String>> addTool(Map<String, dynamic> body) {
    return remote.addTool(body);
  }
}
