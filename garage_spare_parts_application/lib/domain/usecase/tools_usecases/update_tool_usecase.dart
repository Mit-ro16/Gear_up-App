import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/tool_repository.dart';

class UpdateToolUsecase {
  final ToolRepository repo;
  UpdateToolUsecase(this.repo);

  Future<Either<Failure, String>> call(Map<String, dynamic> body) {
    return repo.updateTool(body);
  }
}
