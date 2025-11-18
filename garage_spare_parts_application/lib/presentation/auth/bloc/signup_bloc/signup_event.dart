import 'package:equatable/equatable.dart';

class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class SignUpEvent extends AuthEvent {
  final String fullName;
  final String email;
  final String businessName;

  final String city;
  final String businessRegistrationNumber;
  final String address;
  final String password;
  final String confirmPassword;

  const SignUpEvent(
    this.fullName,
    this.email,
    this.businessName,
    this.businessRegistrationNumber,
    this.city,

    this.address,
    this.password,
    this.confirmPassword,
  );
  @override
  List<Object?> get props => [
    fullName,
    email,
    businessName,
    businessRegistrationNumber,

    city,

    address,
    password,
    confirmPassword,
  ];
}
