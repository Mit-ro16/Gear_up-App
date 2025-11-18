import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<Either<Failure, List<ProductModel>>> getProducts(int factoryId);
  Future<Either<Failure, List<ProductModel>>> searchProducts(String query, int factoryId);
  Future<Either<Failure, String>> addProduct(Map<String, dynamic> body);
  Future<Either<Failure, String>> updateProduct(int id, Map<String, dynamic> body);
  Future<Either<Failure, String>> deleteProduct(int id);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  ProductRemoteDataSourceImpl(this.dio);
  final DioClient dio;

  @override
  Future<Either<Failure, List<ProductModel>>> getProducts(int factoryId) async {
    final res = await dio.getRequest(ApiConstants.getAllProducts,
        query: {"factoryId": factoryId});

    return res.fold((f) => Left(f), (data) {
      if (data is List) {
        return Right(
          data.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList(),
        );
      }
      return const Right([]);
    });
  }

  @override
  Future<Either<Failure, List<ProductModel>>> searchProducts(
      String query, int factoryId) async {
    final res = await dio.getRequest(
      ApiConstants.searchProducts,
      query: {"name": query, "factoryId": factoryId},
    );

    return res.fold((f) => Left(f), (data) {
      if (data is List) {
        return Right(
          data.map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e))).toList(),
        );
      }
      return const Right([]);
    });
  }

  @override
  Future<Either<Failure, String>> addProduct(Map<String, dynamic> body) async {
    final res = await dio.postRequest(ApiConstants.addproducts, data: body);

    return res.fold(
      (f) => Left(f),
      (data) => Right(data["message"] ?? "Product added"),
    );
  }

  @override
  Future<Either<Failure, String>> updateProduct(
      int id, Map<String, dynamic> body) async {
    final res = await dio.putRequest(ApiConstants.updateProducts, data: body);

    return res.fold(
      (f) => Left(f),
      (data) => Right(data["message"] ?? "Product updated"),
    );
  }

  @override
  Future<Either<Failure, String>> deleteProduct(int id) async {
    final res = await dio.deleteRequest(ApiConstants.deleteProducts);

    return res.fold(
      (f) => Left(f),
      (data) => Right(data["message"] ?? "Deleted"),
    );
  }
}
