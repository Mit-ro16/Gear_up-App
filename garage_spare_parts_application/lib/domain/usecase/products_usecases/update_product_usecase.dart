import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';

class UpdateProductUsecase {
  final ProductRepository repo;
  UpdateProductUsecase(this.repo);

  Future<Either<Failure, String>> call(int id, Map<String, dynamic> body) {
    return repo.updateProduct(id, body);
  }
}
