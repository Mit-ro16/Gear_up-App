import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';

class AddProductUsecase {
  final ProductRepository repo;
  AddProductUsecase(this.repo);

  Future<Either<Failure, String>> call(Map<String, dynamic> body) {
    return repo.addProduct(body);
  }
}
