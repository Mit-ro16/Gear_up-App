import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/factory_repository.dart';

class UpdateFactoryUsecase {
  final FactoryRepository repository;

  UpdateFactoryUsecase(this.repository);

  Future<Either<Failure, String>> call({
    required int id,
    required String factoryName,
    required String city,
    required String address,
  }) {
    return repository.updateFactory(
      id: id,
      factoryName: factoryName,
      city: city,
      address: address,
    );
  }
}
