import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/datasources/remote/order_remote_datasource.dart';
import 'package:garage_spare_parts_application/data/model/order_model.dart';
import 'package:garage_spare_parts_application/domain/repository/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {

  OrderRepositoryImpl(this.remote);
  final OrderRemoteDataSource remote;

  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrders() {
    return remote.getAllOrders();
  }
}
