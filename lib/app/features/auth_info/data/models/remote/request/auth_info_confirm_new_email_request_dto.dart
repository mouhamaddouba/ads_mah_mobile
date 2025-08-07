class AuthInfoConfirmNewEmailRequestDto {
  final String email;
  final String code;

  AuthInfoConfirmNewEmailRequestDto({
    required this.email,
    required this.code,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'code': code,
      };
}
