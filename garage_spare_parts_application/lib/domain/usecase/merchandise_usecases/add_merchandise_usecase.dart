import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/merchandise_repository.dart';

class AddMerchandiseUsecase {
  final MerchandiseRepository repository;

  AddMerchandiseUsecase(this.repository);

  Future<Either<Failure, dynamic>> call({
    required String itemName,
    required String itemDescription,
    required int pricePoints,
    required bool inStock,
  }) async {
    return await repository.addMerchandise(
      itemName: itemName,
      itemDescription: itemDescription,
      pricePoints: pricePoints,
      inStock: inStock,
    );
  }
}
