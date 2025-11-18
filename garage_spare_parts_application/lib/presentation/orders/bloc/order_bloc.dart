import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/order_usecases/get_all_orders_usecases.dart';

import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final GetAllOrdersUsecase getAllOrders;

  OrderBloc(this.getAllOrders) : super(OrdersInitial()) {
    on<FetchOrdersEvent>((event, emit) async {
      emit(OrdersLoading());

      final result = await getAllOrders();

      result.fold(
        (failure) => emit(OrdersError(failure.message)),
        (list) => emit(OrdersLoaded(list)),
      );
    });
  }
}
