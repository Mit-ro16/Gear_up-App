import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/get_all_staff_usecase.dart';
import 'package:garage_spare_parts_application/domain/usecase/staff_usecases/search_staff_usecase.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_event.dart';
import 'package:garage_spare_parts_application/presentation/staff/bloc/staff_state.dart';

class StaffBloc extends Bloc<StaffEvent, StaffState> {
  final GetAllStaffUsecase getAllStaff;
  final SearchStaffUsecase searchStaff;

  StaffBloc(this.getAllStaff, this.searchStaff) : super(StaffInitial()) {
    
    // ✅ Fetch staff filtered by role
    on<FetchStaff>((event, emit) async {
      emit(StaffLoading());

      final result = await getAllStaff(event.role);

      result.fold(
        (failure) => emit(StaffError(failure.message)),
        (list) {
          final filtered = list.where((e) => e.role == event.role).toList();
          emit(StaffLoaded(filtered));       // ✅ FIX — filter manually
        },
      );
    });

    // ✅ Search but still apply role filter
    on<SearchStaffEvent>((event, emit) async {
      emit(StaffLoading());

      final result = await searchStaff(event.query);

      result.fold(
        (failure) => emit(StaffError(failure.message)),
        (list) {
          final filtered =
              list.where((e) => e.role == event.role).toList();  // ✅ still filter
          emit(StaffLoaded(filtered));
        },
      );
    });
  }
}
