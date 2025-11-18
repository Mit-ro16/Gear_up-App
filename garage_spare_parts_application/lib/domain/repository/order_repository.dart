import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/order_model.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<OrderModel>>> getAllOrders();
}
