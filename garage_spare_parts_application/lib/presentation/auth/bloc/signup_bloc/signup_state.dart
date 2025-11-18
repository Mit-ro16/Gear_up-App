import 'package:equatable/equatable.dart';

abstract class SignupState extends Equatable {
  const SignupState();

  @override
  List<Object?> get props => [];
}

class SignupInitial extends SignupState {}

class SignupLoading extends SignupState {}

class SignupSuccess extends SignupState {
  const SignupSuccess();

  @override
  List<Object?> get props => [];
}

class SignupFailure extends SignupState {
  final String errorMessage;
  const SignupFailure(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}
