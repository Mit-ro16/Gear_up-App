import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/factory_model.dart';
import 'package:garage_spare_parts_application/domain/repository/factory_repository.dart';

class SearchFactoriesUsecase {
  final FactoryRepository repository;

  SearchFactoriesUsecase(this.repository);

  Future<Either<Failure, List<FactoryModel>>> call(String query) {
    return repository.searchFactories(query);
  }
}
