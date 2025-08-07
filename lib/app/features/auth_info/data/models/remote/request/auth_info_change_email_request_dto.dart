class AuthInfoChangeEmailRequestDto {
  final String email;

  AuthInfoChangeEmailRequestDto({
    required this.email,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
      };
}
