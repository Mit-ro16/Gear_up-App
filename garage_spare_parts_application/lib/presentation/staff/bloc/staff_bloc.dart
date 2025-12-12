import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/delete_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/get_all_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/search_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/update_staff_usecase.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_event.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_state.dart';

class StaffBloc extends Bloc<StaffEvent, StaffState> {
  final GetAllStaffUsecase getAllStaff;
  final SearchStaffUsecase searchStaff;
  final UpdateStaffUsecase updateStaff;
  final DeleteStaffUsecase deleteStaff;

  StaffBloc(
    this.getAllStaff,
    this.searchStaff,
    this.updateStaff,
    this.deleteStaff,
  ) : super(StaffInitial()) {
    
    on<FetchStaff>((event, emit) async {
      emit(StaffLoading());
      final result = await getAllStaff(event.role);

      result.fold(
        (failure) => emit(StaffError(failure.message)),
        (list) {
          final filtered = list.where((e) => e.role == event.role).toList();
          emit(StaffLoaded(filtered));
        },
      );
    });

    on<SearchStaffEvent>((event, emit) async {
      emit(StaffLoading());
      final result = await searchStaff(event.query);

      result.fold(
        (failure) => emit(StaffError(failure.message)),
        (list) {
          final filtered =
              list.where((e) => e.role == event.role).toList();
          emit(StaffLoaded(filtered));
        },
      );
    });

    on<UpdateStaffEvent>((event, emit) async {
      emit(StaffLoading());

      final result = await updateStaff(event.id, event.body);

      result.fold(
        (failure) => emit(StaffError(failure.message)),
        (message) => emit(StaffSuccess(message)),
      );
    });

    on<DeleteStaffEvent>((event, emit) async {
      emit(StaffLoading());

      final result = await deleteStaff(event.id);

      result.fold(
        (failure) => emit(StaffError(failure.message)),
        (message) => emit(StaffSuccess(message)),
      );
    });
  }
}
