import 'package:garage_spare_parts_application/data/model/order_model.dart';

abstract class OrderState {}

class OrdersInitial extends OrderState {}

class OrdersLoading extends OrderState {}

class OrdersLoaded extends OrderState {
  final List<OrderModel> orders;
  OrdersLoaded(this.orders);
}

class OrdersError extends OrderState {
  final String message;
  OrdersError(this.message);
}
