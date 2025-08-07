class AuthForgotPasswordRequestDto {
  final String email;
  final String phoneNumber;
  final bool byEmail;

  AuthForgotPasswordRequestDto({
    required this.email,
    required this.phoneNumber,
    required this.byEmail,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'phoneNumber': phoneNumber,
        'byEmail': byEmail,
      };
}
