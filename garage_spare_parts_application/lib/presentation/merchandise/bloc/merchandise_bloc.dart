import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/add_merchandise_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/delete_merchandise.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/get_all_merchandise_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/merchandise_usecases/update_merchandise_usecase.dart';
import 'merchandise_event.dart';
import 'merchandise_state.dart';

class MerchandiseBloc extends Bloc<MerchandiseEvent, MerchandiseState> {
  final GetAllMerchandiseUsecase getAllMerchandiseUsecase;
  final AddMerchandiseUsecase addMerchandiseUsecase;
  final UpdateMerchandiseUsecase updateMerchandiseUsecase;
  final DeleteMerchandiseUsecase deleteMerchandiseUsecase;

  MerchandiseBloc(
    this.getAllMerchandiseUsecase,
    this.addMerchandiseUsecase,
    this.updateMerchandiseUsecase,
    this.deleteMerchandiseUsecase,
  ) : super(MerchandiseInitial()) {
    on<FetchMerchandiseEvent>(_onFetch);
    on<AddMerchandiseEvent>(_onAdd);
    on<UpdateMerchandiseEvent>(_onUpdate);
    on<DeleteMerchandiseEvent>(_onDelete);
  }

  Future<void> _onFetch(
      FetchMerchandiseEvent event, Emitter<MerchandiseState> emit) async {
    emit(MerchandiseLoading());
    final result = await getAllMerchandiseUsecase();
    result.fold(
      (failure) => emit(MerchandiseError(failure.message)),
      (items) => emit(MerchandiseLoaded(items)),
    );
  }

  Future<void> _onAdd(
      AddMerchandiseEvent event, Emitter<MerchandiseState> emit) async {
    emit(MerchandiseLoading());
    final result = await addMerchandiseUsecase(
      itemName: event.itemName,
      itemDescription: event.itemDescription,
      pricePoints: event.pricePoints,
      inStock: event.inStock,
    );
    result.fold(
      (failure) => emit(MerchandiseError(failure.message)),
      (_) => emit(MerchandiseAdded("Added successfully")),
    );
  }

  Future<void> _onUpdate(
      UpdateMerchandiseEvent event, Emitter<MerchandiseState> emit) async {
    emit(MerchandiseLoading());
    final result = await updateMerchandiseUsecase(
      id: event.id,
      itemName: event.itemName,
      itemDescription: event.itemDescription,
      pricePoints: event.pricePoints,
      inStock: event.inStock,
    );
    result.fold(
      (failure) => emit(MerchandiseError(failure.message)),
      (_) => emit(MerchandiseUpdated("Updated successfully")),
    );
  }

  Future<void> _onDelete(
      DeleteMerchandiseEvent event, Emitter<MerchandiseState> emit) async {
    emit(MerchandiseLoading());
    final result = await deleteMerchandiseUsecase(event.id);
    result.fold(
      (failure) => emit(MerchandiseError(failure.message)),
      (_) => emit(MerchandiseDeleted("Deleted successfully")),
    );
  }
}
