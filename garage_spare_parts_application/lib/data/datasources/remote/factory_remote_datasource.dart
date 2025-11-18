import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/constants/string_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/factory_model.dart';

abstract class FactoryRemoteDataSource {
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

class FactoryRemoteDataSourceImpl implements FactoryRemoteDataSource {

  FactoryRemoteDataSourceImpl(this.dioClient);
  final DioClient dioClient;

  @override
  Future<Either<Failure, List<FactoryModel>>> getAllFactories() async {
    final result = await dioClient.getRequest(ApiConstants.getAllFactories);

    return result.fold((failure) => Left(failure), (data) {
      final List rawList = data;
      final factories = rawList
          .map((e) => FactoryModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
      return Right(factories);
    });
  }

  @override
  Future<Either<Failure, String>> createFactory({
    required String factoryName,
    required String city,
    required String address,
  }) async {
    final result = await dioClient.postRequest(
     ApiConstants.createFactories,
      data: {
        "factoryName": factoryName,
        "city": city,
        "address": address,
      },
    );

    return result.fold(
      (failure) => Left(failure),
      (data) => Right(data["message"] ?? StringConstants.factoryCreated),
    );
  }

  @override
  Future<Either<Failure, String>> deleteFactory(int id) async {
    final result = await dioClient.deleteRequest(ApiConstants.deleteFactory);

    return result.fold(
      (failure) => Left(failure),
      (data) {
        if (data is Map && data[StringConstants.message] != null) {
          return Right(data[StringConstants.message]);
        }
        if (data is String) return Right(data);
        return const Right("Factory deleted");
      },
    );
  }

  @override
  Future<Either<Failure, String>> updateFactory({
    required int id,
    required String factoryName,
    required String city,
    required String address,
  }) async {
    final result = await dioClient.putRequest(
     ApiConstants.updateFactory,
      data: {
        "factoryName": factoryName,
        "city": city,
        "address": address,
      },
    );

    return result.fold(
      (failure) => Left(failure),
      (data) => Right(data["message"] ?? "Updated successfully"),
    );
  }

  @override
  Future<Either<Failure, List<FactoryModel>>> searchFactories(String query) async {
    final result = await dioClient.getRequest(
      ApiConstants.searchFactory,
      query: {"name": query},
    );

    return result.fold(
      (failure) => Left(failure),
      (data) {
        final List list = data;
        return Right(
          list
              .map((e) => FactoryModel.fromJson(Map<String, dynamic>.from(e)))
              .toList(),
        );
      },
    );
  }
}
