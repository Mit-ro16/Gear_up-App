import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/data/model/product_model.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';

class GetAllProductsUsecase {
  final ProductRepository repo;
  GetAllProductsUsecase(this.repo);

  Future<Either<Failure, List<ProductModel>>> call(int factoryId) {
    return repo.getProducts(factoryId);
  }
}
