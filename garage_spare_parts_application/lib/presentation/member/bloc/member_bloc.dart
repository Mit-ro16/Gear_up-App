import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/distributors_usecases/get_all_members_usecase.dart';
import 'member_event.dart';
import 'member_state.dart';

class MemberBloc extends Bloc<MemberEvent, MemberState> {
  final GetAllMembersUsecase getAllMembersUsecase;

  MemberBloc(this.getAllMembersUsecase) : super(MemberInitial()) {
    on<FetchMembersEvent>(_onFetchMembers);
  }

  Future<void> _onFetchMembers(
      FetchMembersEvent event, Emitter<MemberState> emit) async {
    emit(MemberLoading());

    final result = await getAllMembersUsecase();

    result.fold(
      (failure) => emit(MemberError(failure.message)),
      (members) => emit(MemberLoaded(members)),
    );
  }
}
