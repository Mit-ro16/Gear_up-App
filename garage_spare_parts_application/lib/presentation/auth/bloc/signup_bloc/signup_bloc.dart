import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:garage_spare_parts_application/domain/usecase/auth_usecases/signup_usecase.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_event.dart';
import 'package:garage_spare_parts_application/presentation/auth/bloc/signup_bloc/signup_state.dart';

class SignupBloc extends Bloc<SignUpEvent, SignupState> {
  final SignupUsecase signupUsecase;

  SignupBloc(this.signupUsecase) : super(SignupInitial()) {
    on<SignUpEvent>((event, emit) async {
      emit(SignupLoading());

      final result = await signupUsecase(
        event.fullName,
        event.email,
        event.businessName,
        event.businessRegistrationNumber,
        event.city,
        event.address,
        event.password,
        event.confirmPassword,
      );

      result.fold(
        (failure) => emit(SignupFailure(failure.message)),
        (data) => emit(const SignupSuccess()),
      );
    });
  }
}
