import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';

class UserInfo {
  final int? id;
  final String? username;
  final String? profilePictureUri;
  final String? memberSince;
  final String? lastSeenAt;
  final int? postedAdCount;
  final List<UserInfo>? followers;
  final bool? isOnline;

  const UserInfo({
    this.id,
    this.username,
    this.profilePictureUri,
    this.memberSince,
    this.lastSeenAt,
    this.postedAdCount,
    this.followers,
    this.isOnline,
  });

  const UserInfo.defaultObj()
      : this(
          id: -1,
          username: '',
          profilePictureUri: '',
          memberSince: '',
          lastSeenAt: '',
          postedAdCount: -1,
          followers: const [],
          isOnline: false,
        );

  factory UserInfo.fromJson(
    Map<String, dynamic> json,
  ) {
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
      followers: followers,
      isOnline: (json['isOnline'] as String?) == null ? null : (json['isOnline'] as String) == '1',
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