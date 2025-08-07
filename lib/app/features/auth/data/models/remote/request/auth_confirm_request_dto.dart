class AuthConfirmRequestDto {
  final String email;
  final String phoneNumber;
  final bool byEmail;
  final String code;

  AuthConfirmRequestDto({
    required this.email,
    required this.phoneNumber,
    required this.byEmail,
    required this.code,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'email': email,
        'phoneNumber': phoneNumber,
        'byEmail': byEmail,
        'code': code,
      };
}
