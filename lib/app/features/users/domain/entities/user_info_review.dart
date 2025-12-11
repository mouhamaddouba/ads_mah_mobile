import 'user_info.dart';

class UserInfoReview {
  final int? rating;
  final String? text;
  final String? createdAt;
  final UserInfo? user;

  const UserInfoReview({
    this.rating,
    this.text,
    this.createdAt,
    this.user,
  });

  UserInfoReview.defaultObj()
      : this(
          rating: -1,
          text: '',
          createdAt: '',
          user: UserInfo.defaultObj(),
        );

  factory UserInfoReview.fromJson(
    Map<String, dynamic> json,
  ) {
    final userMap = json['user'] as Map<String, dynamic>?;
    final user = userMap == null
        ? null
        : UserInfo.fromJson(
            userMap,
          );

    return UserInfoReview(
      rating: (json['rating'] as String?) == null ? null : int.tryParse(json['rating'] as String),
      text: json['text'] as String?,
      createdAt: json['createdAt'] as String?,
      user: user,
    );
  }

  UserInfoReview copyWith({
    int? rating,
    String? text,
    String? createdAt,
    UserInfo? user,
  }) =>
      UserInfoReview(
        rating: rating ?? this.rating,
        text: text ?? this.text,
        createdAt: createdAt ?? this.createdAt,
        user: user ?? this.user,
      );
}