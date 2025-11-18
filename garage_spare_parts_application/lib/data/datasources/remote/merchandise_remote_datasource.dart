import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/merchandise_model.dart';

class MerchandiseRemoteDataSource {

  MerchandiseRemoteDataSource(this.dioClient);
  final DioClient dioClient;

  Future<Either<Failure, List<MerchandiseModel>>> getAllMerchandise() async {
    final response = await dioClient.getRequest(ApiConstants.getAllMerchandise);

    return response.fold(
      (failure) => Left(failure),
      (data) {
        if (data is List) {
          final items =
              data.map((json) => MerchandiseModel.fromJson(json)).toList();
          return Right(items);
        } else {
          return Left(Failure(message: 'Unexpected response format'));
        }
      },
    );
  }

  Future<Either<Failure, dynamic>> addMerchandise({
  required String itemName,
  required String itemDescription,
  required int pricePoints,
  required bool inStock,
}) async {
  final data = {
    "itemName": itemName,
    "itemDescription": itemDescription,
    "pricePoints": pricePoints,
    "inStock": inStock,
  };

  final response = await dioClient.postRequest(ApiConstants.addMerchandise, data: data);
  return response.fold(
    (failure) => Left(failure),
    (result) => Right(result),
  );
}

Future<Either<Failure, dynamic>> updateMerchandise({
  required int id,
  required String itemName,
  required String itemDescription,
  required int pricePoints,
  required bool inStock,
}) async {
  final data = {
    "itemName": itemName,
    "itemDescription": itemDescription,
    "pricePoints": pricePoints,
    "inStock": inStock,
  };

  final response = await dioClient.putRequest("${ApiConstants.updateMerchandise}$id", data: data);
  return response.fold(
    (failure) => Left(failure),
    (result) => Right(result),
  );
}

Future<Either<Failure, dynamic>> deleteMerchandise(int id) async {
  final response = await dioClient.deleteRequest("${ApiConstants.deleteMerchandise}$id");
  return response.fold(
    (failure) => Left(failure),
    (result) => Right(result),
  );
}

}
