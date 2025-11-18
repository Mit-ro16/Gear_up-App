import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/merchandise_remote_datasource.dart';
import 'package:garage_spare_parts_application/domain/entity/merchandise_entity.dart';
import 'package:garage_spare_parts_application/domain/repository/merchandise_repository.dart';

class MerchandiseRepositoryImpl implements MerchandiseRepository {

  MerchandiseRepositoryImpl(this.remoteDataSource);
  final MerchandiseRemoteDataSource remoteDataSource;

  @override
  Future<Either<Failure, List<MerchandiseEntity>>> getAllMerchandise() {
    return remoteDataSource.getAllMerchandise();
  }

  @override
Future<Either<Failure, dynamic>> addMerchandise({
  required String itemName,
  required String itemDescription,
  required int pricePoints,
  required bool inStock,
}) async {
  return await remoteDataSource.addMerchandise(
    itemName: itemName,
    itemDescription: itemDescription,
    pricePoints: pricePoints,
    inStock: inStock,
  );
}
@override
Future<Either<Failure, dynamic>> updateMerchandise({
  required int id,
  required String itemName,
  required String itemDescription,
  required int pricePoints,
  required bool inStock,
}) async {
  return await remoteDataSource.updateMerchandise(
    id: id,
    itemName: itemName,
    itemDescription: itemDescription,
    pricePoints: pricePoints,
    inStock: inStock,
  );
}

@override
Future<Either<Failure, dynamic>> deleteMerchandise(int id) async {
  return await remoteDataSource.deleteMerchandise(id);
}


}
