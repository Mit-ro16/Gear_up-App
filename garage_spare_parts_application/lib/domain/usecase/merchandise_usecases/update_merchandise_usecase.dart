import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/merchandise_repository.dart';

class UpdateMerchandiseUsecase {
  final MerchandiseRepository repository;

  UpdateMerchandiseUsecase(this.repository);

  Future<Either<Failure, dynamic>> call({
    required int id,
    required String itemName,
    required String itemDescription,
    required int pricePoints,
    required bool inStock,
  }) async {
    return await repository.updateMerchandise(
      id: id,
      itemName: itemName,
      itemDescription: itemDescription,
      pricePoints: pricePoints,
      inStock: inStock,
    );
  }
}
