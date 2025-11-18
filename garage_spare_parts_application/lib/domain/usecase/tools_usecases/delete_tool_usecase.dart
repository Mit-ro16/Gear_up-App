import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/tool_repository.dart';

class DeleteToolUsecase {
  final ToolRepository repo;
  DeleteToolUsecase(this.repo);

  Future<Either<Failure, String>> call() {
    return repo.deleteTool();
  }
}
