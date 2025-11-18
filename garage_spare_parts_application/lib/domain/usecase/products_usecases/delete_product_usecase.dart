import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';

class DeleteProductUsecase {
  final ProductRepository repo;
  DeleteProductUsecase(this.repo);

  Future<Either<Failure, String>> call(int id) {
    return repo.deleteProduct(id);
  }
}
