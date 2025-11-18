import 'package:dartz/dartz.dart';
import 'package:garage_spare_parts_application/core/network/failure.dart';
import 'package:garage_spare_parts_application/data/model/order_model.dart';
import 'package:garage_spare_parts_application/domain/repository/order_repository.dart';

class GetAllOrdersUsecase {
  final OrderRepository repo;

  GetAllOrdersUsecase(this.repo);

  Future<Either<Failure, List<OrderModel>>> call() {
    return repo.getAllOrders();
  }
}
