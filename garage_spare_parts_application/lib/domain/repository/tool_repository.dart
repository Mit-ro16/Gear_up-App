import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/tools_model.dart';

abstract class ToolRepository {
  
  Future<Either<Failure, List<ToolModel>>> getAllTools();

  
  Future<Either<Failure, String>> deleteTool();

  
  Future<Either<Failure, String>> updateTool(Map<String, dynamic> body);

  
  Future<Either<Failure, List<ToolModel>>> searchTools(String query, int factoryId);

  
  Future<Either<Failure, String>> addTool(Map<String, dynamic> body);
}
