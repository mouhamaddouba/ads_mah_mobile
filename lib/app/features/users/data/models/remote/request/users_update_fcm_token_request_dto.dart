class UsersUpdateFcmTokenRequestDto {
  final String fcmToken;

  UsersUpdateFcmTokenRequestDto({
    required this.fcmToken,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
        'fcmToken': fcmToken,
      };
}
