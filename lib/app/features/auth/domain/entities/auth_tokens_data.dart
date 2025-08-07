class AuthTokensData {
  final String token;
  final String refreshToken;

  AuthTokensData({
    required this.token,
    required this.refreshToken,
  });

  factory AuthTokensData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthTokensData(
        token: json['token'],
        refreshToken: json['refreshToken'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'token': token,
        'refreshToken': refreshToken,
      };

  AuthTokensData copyWith({
    String? token,
    String? refreshToken,
  }) =>
      AuthTokensData(
        token: token ?? this.token,
        refreshToken: refreshToken ?? this.refreshToken,
      );
}
