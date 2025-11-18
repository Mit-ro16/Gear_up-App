import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/product_model.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductModel>>> getProducts(int factoryId);
  Future<Either<Failure, List<ProductModel>>> searchProducts(String query, int factoryId);
  Future<Either<Failure, String>> addProduct(Map<String, dynamic> body);
  Future<Either<Failure, String>> updateProduct(int id, Map<String, dynamic> body);
  Future<Either<Failure, String>> deleteProduct(int id);
}
