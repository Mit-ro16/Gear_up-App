import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/factory_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/factory_model.dart';
import 'package:garage_spare_parts_application/domain/repository/factory_repository.dart';

class FactoryRepositoryImpl implements FactoryRepository {

  FactoryRepositoryImpl(this.remote);
  final FactoryRemoteDataSource remote;

  @override
  Future<Either<Failure, List<FactoryModel>>> getAllFactories() {
    return remote.getAllFactories();
  }

  @override
  Future<Either<Failure, String>> createFactory({
    required String factoryName,
    required String city,
    required String address,
  }) {
    return remote.createFactory(
      factoryName: factoryName,
      city: city,
      address: address,
    );
  }

  @override
  Future<Either<Failure, String>> deleteFactory(int id) {
    return remote.deleteFactory(id);
  }

  @override
  Future<Either<Failure, String>> updateFactory({
    required int id,
    required String factoryName,
    required String city,
    required String address,
  }) {
    return remote.updateFactory(
      id: id,
      factoryName: factoryName,
      city: city,
      address: address,
    );
  }

  @override
  Future<Either<Failure, List<FactoryModel>>> searchFactories(String query) {
    return remote.searchFactories(query);
  }
}
