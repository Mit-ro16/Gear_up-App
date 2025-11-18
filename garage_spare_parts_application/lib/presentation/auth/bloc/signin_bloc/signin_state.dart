import 'package:equatable/equatable.dart';

abstract class SigninState extends Equatable {
  const SigninState();

  @override
  List<Object?> get props => [];
}

class SigninInitial extends SigninState {}

class SigninLoading extends SigninState {}

class SigninSuccess extends SigninState {
  final String message;
  final String userRole;
  final int? factoryId; 
  final String? userName; 

  const SigninSuccess({
    required this.message,
    required this.userRole,
    this.factoryId,
    this.userName,
  });

  @override
  List<Object?> get props => [message, userRole, factoryId, userName];
}

class SigninFailure extends SigninState {
  final String message;

  const SigninFailure(this.message);

  @override
  List<Object?> get props => [message];
}
