import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_json_utils.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:intl/intl.dart';

import '../../core/values/constants/users_constants.dart';
import 'user_info_review.dart';

class UserInfo {
  final int? id;
  final String? username;
  final String? profilePictureUri;
  final String? memberSince;
  final String? lastSeenAt;
  final int? postedAdCount;
  final int? aggregateRating;
  final bool? isOnlineVisibilityActivated;
  final String? bio;
  final String? address;
  final List<Ad>? postedAds;
  final List<UserInfo>? followers;
  final List<UserInfoReview>? reviews;

  bool? get isOnlineByLastSeenAt {
    if (lastSeenAt.isNullOrEmpty) {
      return null;
    }

    final lastSeenAtDateTime = _parseStupidDateTime(
      lastSeenAt,
    )!;
    final now = DateTime.now();

    final difference = now
        .difference(
          lastSeenAtDateTime,
        )
        .inSeconds;

    return difference.abs() <= UsersConstants.isOnlineTimeMarginSeconds;
  }

  List<UserInfoReview>? get usersReviews {
    if (reviews.isNullOrEmpty) {
      return null;
    }

    return reviews?.where(
      (
        UserInfoReview review,
      ) {
        return review.user != null;
      },
    ).toList();
  }

  List<UserInfoReview>? get reviewsWithComments {
    if (reviews.isNullOrEmpty) {
      return null;
    }

    return reviews?.where(
      (
        UserInfoReview review,
      ) {
        return review.text != null;
      },
    ).toList();
  }

  double? get usersReviewsAverage {
    if (usersReviews.isNullOrEmpty) {
      return null;
    }

    double total = 0;
    for (final review in usersReviews!) {
      total = total + (review.rating ?? 0);
    }
    return total / usersReviews!.length;
  }

  List<UserInfoReview>? get automaticReviews {
    if (reviews.isNullOrEmpty) {
      return null;
    }

    return reviews?.where(
      (
        UserInfoReview review,
      ) {
        return review.user == null;
      },
    ).toList();
  }

  double? get automaticReviewsAverage {
    if (automaticReviews.isNullOrEmpty) {
      return null;
    }

    double total = 0;
    for (final review in automaticReviews!) {
      total = total + (review.rating ?? 0);
    }
    return total / automaticReviews!.length;
  }

  const UserInfo({
    this.id,
    this.username,
    this.profilePictureUri,
    this.memberSince,
    this.lastSeenAt,
    this.postedAdCount,
    this.aggregateRating,
    this.isOnlineVisibilityActivated,
    this.bio,
    this.address,
    this.postedAds,
    this.followers,
    this.reviews,
  });

  static DateTime? _parseStupidDateTime(
    String? dateTime,
  ) {
    if (dateTime.isNullOrEmpty) {
      return null;
    }

    try {
      if (dateTime!.contains('T')) {
        final format = DateFormat(
          "yyyy-MM-ddTHH:mm:ss.SSS",
        );
        return format.parse(
          dateTime,
        );
      } else {
        final format = DateFormat(
          "yyyy-MM-dd HH:mm:ss",
        );
        return format.parse(
          dateTime,
        );
      }
    } catch (_) {
      return DateTime.tryParse(
        dateTime!,
      );
    }
  }

  const UserInfo.defaultObj()
      : this(
          id: -1,
          username: '',
          profilePictureUri: '',
          memberSince: '',
          lastSeenAt: '',
          postedAdCount: -1,
          aggregateRating: -1,
          isOnlineVisibilityActivated: true,
          bio: '',
          address: '',
          postedAds: const [],
          followers: const [],
          reviews: const [],
        );

  factory UserInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final postedAdsMaps = (json['postedAds'] as List?)?.cast<Map<String, dynamic>?>();
    final postedAds = <Ad>[];

    if (postedAdsMaps.isNotNullOrEmpty) {
      for (final postedAdMap in postedAdsMaps!) {
        if (postedAdMap != null) {
          final postedAd = Ad.fromJson(
            postedAdMap,
          );

          postedAds.add(
            postedAd,
          );
        }
      }
    }

    final followersMaps = (json['followers'] as List?)?.cast<Map<String, dynamic>?>();
    final followers = <UserInfo>[];

    if (followersMaps.isNotNullOrEmpty) {
      for (final followerMap in followersMaps!) {
        if (followerMap != null) {
          final follower = UserInfo.fromJson(
            followerMap,
          );

          followers.add(
            follower,
          );
        }
      }
    }

    final reviewsMaps = (json['othersReviews'] as List?)?.cast<Map<String, dynamic>?>();
    final reviews = <UserInfoReview>[];

    if (reviewsMaps.isNotNullOrEmpty) {
      for (final reviewMap in reviewsMaps!) {
        if (reviewMap != null) {
          final review = UserInfoReview.fromJson(
            reviewMap,
          );

          reviews.add(
            review,
          );
        }
      }
    }

    return UserInfo(
      id: AppJsonUtils.asInt(json['id']),
      username: AppJsonUtils.asString(json['username']),
      profilePictureUri: AppJsonUtils.mediaUrl(
        json['profilePic'],
        prefix: '${AppUrls.serverUrl}/storage/',
      ),
      memberSince: AppJsonUtils.asString(json['memberSince']),
      lastSeenAt: AppJsonUtils.asString(json['lastSeenAt']),
      postedAdCount: AppJsonUtils.asInt(json['postedAdCount']),
      // The average rating can be fractional (4.5): a strict int cast failed the whole list
      aggregateRating: AppJsonUtils.asInt(json['aggregateRating']),
      isOnlineVisibilityActivated: AppJsonUtils.asBool(json['isOnline']),
      bio: AppJsonUtils.asString(json['bio']),
      address: AppJsonUtils.asString(json['address']),
      postedAds: postedAds.isNullOrEmpty ? null : postedAds,
      followers: followers.isNullOrEmpty ? null : followers,
      reviews: reviews.isNullOrEmpty ? null : reviews,
    );
  }

  UserInfo copyWith({
    int? id,
    String? username,
    String? profilePictureUri,
    String? memberSince,
    String? lastSeenAt,
    int? postedAdCount,
    int? aggregateRating,
    List<UserInfo>? followers,
    List<UserInfoReview>? reviews,
    bool? isOnlineVisibilityActivated,
  }) =>
      UserInfo(
        id: id ?? this.id,
        username: username ?? this.username,
        profilePictureUri: profilePictureUri ?? this.profilePictureUri,
        memberSince: memberSince ?? this.memberSince,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        postedAdCount: postedAdCount ?? this.postedAdCount,
        aggregateRating: aggregateRating ?? this.aggregateRating,
        followers: followers ?? this.followers,
        reviews: reviews ?? this.reviews,
        isOnlineVisibilityActivated: isOnlineVisibilityActivated ?? this.isOnlineVisibilityActivated,
      );
}
