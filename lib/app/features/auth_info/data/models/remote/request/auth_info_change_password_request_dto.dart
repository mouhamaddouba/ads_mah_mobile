class AuthInfoChangePasswordRequestDto {
  final String oldPassword;
  final String newPassword;

  AuthInfoChangePasswordRequestDto({
    required this.oldPassword,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'oldPassword': oldPassword,
        'newPassword': newPassword,
      };
}
