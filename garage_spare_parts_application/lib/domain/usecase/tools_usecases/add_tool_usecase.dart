import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/tool_repository.dart';

class AddToolUsecase {
  final ToolRepository repo;
  AddToolUsecase(this.repo);

  Future<Either<Failure, String>> call({
    required String toolName,
    required String toolType,
    required String toolCategory,
    required int quantity,
    required String toolNature,
    required int factoryId, 
  }) {
    return repo.addTool({
      "toolName": toolName,
      "toolType": toolType,
      "toolCategory": toolCategory,
      "quantity": quantity,
      "toolNature": toolNature,
      "factoryId": factoryId, 
    });
  }
}
