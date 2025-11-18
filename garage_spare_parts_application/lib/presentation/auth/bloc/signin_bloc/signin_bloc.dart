import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/data/datasources/local/shared_prefrences/shared_prefrences.dart';
import 'package:garage_spare_parts_application/domain/usecase/auth_usecases/signin_usecase.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_event.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signin_bloc/signin_state.dart';

class SigninBloc extends Bloc<SigninEvent, SigninState> {
  final SigninUsecase signinUsecase;

  SigninBloc(this.signinUsecase) : super(SigninInitial()) {
    on<SignInEvent>((event, emit) async {
      emit(SigninLoading());

      final result = await signinUsecase(event.email, event.password);

      
      await result.fold(
        (failure) async {
          emit(SigninFailure(failure.message));
        },
        (entity) async {
        // TODO(Mitali): mke sure the user login session is persisted and doesnt reset on app restart.
          await SharedPrefs.saveToken(entity.accessToken);
          await SharedPrefs.saveRefreshToken(entity.refreshToken);
          await SharedPrefs.saveRole(entity.role);

          emit(SigninSuccess(
            message: entity.message,
            userRole: entity.role,
          ));
        },
      );
    });
  }
}

