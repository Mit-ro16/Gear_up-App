import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/tools_model.dart';
import 'package:garage_spare_parts_application/domain/repository/tool_repository.dart';

class GetAllToolsUsecase {
  GetAllToolsUsecase(this.repo);
  final ToolRepository repo;

  Future<Either<Failure, List<ToolModel>>> call() {
    return repo.getAllTools();
  }
}
