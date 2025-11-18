import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/entity/merchandise_entity.dart';

abstract class MerchandiseRepository {
  Future<Either<Failure, List<MerchandiseEntity>>> getAllMerchandise();

  Future<Either<Failure, dynamic>> addMerchandise({
  required String itemName,
  required String itemDescription,
  required int pricePoints,
  required bool inStock,
});
Future<Either<Failure, dynamic>> updateMerchandise({
  required int id,
  required String itemName,
  required String itemDescription,
  required int pricePoints,
  required bool inStock,
});

Future<Either<Failure, dynamic>> deleteMerchandise(int id);

}

