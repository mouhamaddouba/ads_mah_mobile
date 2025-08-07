class AuthResendConfirmCodeRequestDto {
  final String email;
  final String phoneNumber;
  final bool byEmail;

  AuthResendConfirmCodeRequestDto({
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
