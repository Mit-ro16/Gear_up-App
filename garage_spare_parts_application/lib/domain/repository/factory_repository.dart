import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/factory_model.dart';

abstract class FactoryRepository {
  Future<Either<Failure, List<FactoryModel>>> getAllFactories();

  Future<Either<Failure, String>> createFactory({
    required String factoryName,
    required String city,
    required String address,
  });

  Future<Either<Failure, String>> deleteFactory(int id);

  Future<Either<Failure, String>> updateFactory({
    required int id,
    required String factoryName,
    required String city,
    required String address,
  });

 
  Future<Either<Failure, List<FactoryModel>>> searchFactories(String query);
}
