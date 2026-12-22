import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
import 'package:intl/intl.dart';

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

  String? get parsedCreatedAt {
    if (createdAt.isNullOrEmpty) {
      return null;
    }

    final format = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
    );
    final dateTime = format.parse(
      createdAt!,
    );

    return DateFormat(
      'dd/MM/yyyy',
    ).format(
      dateTime,
    );
  }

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
      rating: AppJsonUtils.asInt(json['rating']),
      text: AppJsonUtils.asString(json['text']),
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