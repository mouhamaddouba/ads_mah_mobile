import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ad.dart';
import 'package:intl/intl.dart';

import '../../core/values/constants/users_constants.dart';

class UserInfo {
  final int? id;
  final String? username;
  final String? profilePictureUri;
  final String? memberSince;
  final String? lastSeenAt;
  final int? postedAdCount;
  final bool? isOnline;
  final String? bio;
  final String? address;
  final List<Ad>? postedAds;
  final List<UserInfo>? followers;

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

  const UserInfo({
    this.id,
    this.username,
    this.profilePictureUri,
    this.memberSince,
    this.lastSeenAt,
    this.postedAdCount,
    this.isOnline,
    this.bio,
    this.address,
    this.postedAds,
    this.followers,
  });

  static DateTime? _parseStupidDateTime(
    String? dateTime,
  ) {
    if (dateTime.isNullOrEmpty) {
      return null;
    }

    final format = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
    );
    final parsed = format.parse(
      dateTime!,
    );

    return parsed;
  }

  const UserInfo.defaultObj()
      : this(
          id: -1,
          username: '',
          profilePictureUri: '',
          memberSince: '',
          lastSeenAt: '',
          postedAdCount: -1,
          isOnline: false,
          bio: '',
          address: '',
          postedAds: const [],
          followers: const [],
        );

  factory UserInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final postedAdsMaps = (json['postedAds'] as List?)?.cast<Map<String, dynamic>>();
    List<Ad>? postedAds;
    if (postedAdsMaps != null && postedAdsMaps.isNotEmpty) {
      postedAds = postedAdsMaps.map(
        (
          Map<String, dynamic> postedAdMap,
        ) {
          final postedAd = Ad.fromJson(
            postedAdMap,
          );
          return postedAd;
        },
      ).toList();
    }

    final followersMaps = (json['followers'] as List?)?.cast<Map<String, dynamic>>();
    List<UserInfo>? followers;
    if (followersMaps != null && followersMaps.isNotEmpty) {
      followers = followersMaps.map(
        (
          Map<String, dynamic> followerMap,
        ) {
          final follower = UserInfo.fromJson(
            followerMap,
          );
          return follower;
        },
      ).toList();
    }

    return UserInfo(
      id: json['id'] as int?,
      username: json['username'] as String?,
      profilePictureUri: (json['profilePic'] as String?) == null
          ? null
          : '${AppUrls.serverUrl}/storage/${json['profilePic'] as String}',
      memberSince: json['memberSince'] as String?,
      lastSeenAt: json['lastSeenAt'] as String?,
      postedAdCount: json['postedAdCount'] as int?,
      isOnline: (json['isOnline'] as String?) == null ? null : (json['isOnline'] as String) == '1',
      bio: json['bio'] as String?,
      address: json['address'] as String?,
      postedAds: postedAds,
      followers: followers,
    );
  }

  UserInfo copyWith({
    int? id,
    String? username,
    String? profilePictureUri,
    String? memberSince,
    String? lastSeenAt,
    int? postedAdCount,
    List<UserInfo>? followers,
    bool? isOnline,
  }) =>
      UserInfo(
        id: id ?? this.id,
        username: username ?? this.username,
        profilePictureUri: profilePictureUri ?? this.profilePictureUri,
        memberSince: memberSince ?? this.memberSince,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        postedAdCount: postedAdCount ?? this.postedAdCount,
        followers: followers ?? this.followers,
        isOnline: isOnline ?? this.isOnline,
      );
}