import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/factory_repository.dart';

class DeleteFactoryUsecase {

  DeleteFactoryUsecase(this.repository);
  final FactoryRepository repository;

  Future<Either<Failure, String>> call(int id) {
    return repository.deleteFactory(id);
  }
}
