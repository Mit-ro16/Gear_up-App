import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/product_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/product_model.dart';
import 'package:garage_spare_parts_application/domain/repository/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {

  ProductRepositoryImpl(this.remote);
  final ProductRemoteDataSource remote;

  @override
  Future<Either<Failure, List<ProductModel>>> getProducts(int factoryId) {
    return remote.getProducts(factoryId);
  }

  @override
  Future<Either<Failure, List<ProductModel>>> searchProducts(
      String query, int factoryId) {
    return remote.searchProducts(query, factoryId);
  }

  @override
  Future<Either<Failure, String>> addProduct(Map<String, dynamic> body) {
    return remote.addProduct(body);
  }

  @override
  Future<Either<Failure, String>> updateProduct(
      int id, Map<String, dynamic> body) {
    return remote.updateProduct(id, body);
  }

  @override
  Future<Either<Failure, String>> deleteProduct(int id) {
    return remote.deleteProduct(id);
  }
}
