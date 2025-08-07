class AuthInfoTokensData {
  final String token;
  final String refreshToken;

  AuthInfoTokensData({
    required this.token,
    required this.refreshToken,
  });

  factory AuthInfoTokensData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthInfoTokensData(
        token: json['token'],
        refreshToken: json['refreshToken'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'token': token,
        'refreshToken': refreshToken,
      };

  AuthInfoTokensData copyWith({
    String? token,
    String? refreshToken,
  }) =>
      AuthInfoTokensData(
        token: token ?? this.token,
        refreshToken: refreshToken ?? this.refreshToken,
      );
}
