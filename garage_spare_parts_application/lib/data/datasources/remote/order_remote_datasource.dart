import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/constants/api_constants.dart';
import 'package:garage_spare_parts_application/core/network/dio_client.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<Either<Failure, List<OrderModel>>> getAllOrders();
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {

  OrderRemoteDataSourceImpl(this.dio);
  final DioClient dio;

  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrders() async {
    final response = await dio.getRequest(ApiConstants.getAllOrders);

    return response.fold(
      (failure) => Left(failure),
      (data) {
        final List list = data;
        return Right(list.map((e) => OrderModel.fromJson(e)).toList());
      },
    );
  }
}
