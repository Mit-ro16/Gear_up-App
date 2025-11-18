class SigninEntity {
  final String email;
  final String role;
  final String message;
  final String accessToken;
  final String refreshToken;

  SigninEntity({
    required this.email,
    required this.role,
    required this.message,
    required this.accessToken,
    required this.refreshToken,
  });
}
