import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/data/model/product_model.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';

class SearchProductsUsecase {
  final ProductRepository repo;
  SearchProductsUsecase(this.repo);

  Future<Either<Failure, List<ProductModel>>> call(
      String query, int factoryId) {
    return repo.searchProducts(query, factoryId);
  }
}
