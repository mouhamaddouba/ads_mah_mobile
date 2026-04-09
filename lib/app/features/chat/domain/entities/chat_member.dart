import 'package:ads_mah_mobile/app/features/users/domain/entities/user_info.dart';

/// Represents a chat member (user) in the chat system.
class ChatMember {
  final int id;
  final String username;
  final String firstName;
  final String lastName;
  final String? profilePictureUri;
  final String? lastSeenAt;
  final String? memberSince;
  final bool isOnline;
  final bool blockedCurrentUser;
  final int rawBlockedStatus;

  const ChatMember({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.profilePictureUri,
    required this.lastSeenAt,
    required this.memberSince,
    required this.isOnline,
    required this.blockedCurrentUser,
    this.rawBlockedStatus = 0,
  });

  ChatMember.defaultObj()
      : this(
          id: 0,
          username: '',
          firstName: '',
          lastName: '',
          profilePictureUri: null,
          lastSeenAt: null,
          memberSince: null,
          isOnline: false,
          blockedCurrentUser: false,
        );

  String get fullName => '$firstName $lastName'.trim();

  factory ChatMember.fromJson(
    Map<String, dynamic> json,
  ) {
    // Handle isOnline which can be a string ("1" or "") or bool
    final isOnlineValue = json['is_online'];
    bool isOnline = false;
    if (isOnlineValue is bool) {
      isOnline = isOnlineValue;
    } else if (isOnlineValue is String) {
      isOnline = isOnlineValue == '1' || isOnlineValue.toLowerCase() == 'true';
    } else if (isOnlineValue is int) {
      isOnline = isOnlineValue == 1;
    }

    final blockedValue = json['blockedCurrentUser'];
    bool blocked = false;
    int rawBlocked = 0;
    if (blockedValue is bool) {
      blocked = blockedValue;
      rawBlocked = blocked ? 1 : 0;
    } else if (blockedValue is int) {
      blocked = blockedValue != 0;
      rawBlocked = blockedValue;
    } else if (blockedValue is String) {
      rawBlocked = int.tryParse(blockedValue) ?? 0;
      blocked = rawBlocked != 0;
    }

    return ChatMember(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      username: json['username']?.toString() ?? '',
      firstName: json['first_name']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? '',
      profilePictureUri: json['profile_pic']?.toString(),
      lastSeenAt: json['last_seen_at']?.toString(),
      memberSince: json['member_since']?.toString(),
      isOnline: isOnline,
      blockedCurrentUser: blocked,
      rawBlockedStatus: rawBlocked,
    );
  }

  factory ChatMember.fromGraphQL(
    Map<String, dynamic> json,
  ) {
    try {
      // Robustly handle if json is empty or malformed
      if (json.isEmpty) return ChatMember.defaultObj();

      // Handle isOnline which can be a string ("1" or "") or bool
      final isOnlineValue = json['isOnline'];
      bool isOnline = false;
      if (isOnlineValue is bool) {
        isOnline = isOnlineValue;
      } else if (isOnlineValue is String) {
        isOnline = isOnlineValue == '1' || isOnlineValue.toLowerCase() == 'true';
      }

      final profilePic = json['profilePic'];
      String? profilePicStr;
      if (profilePic is String) {
        profilePicStr = profilePic;
      } else if (profilePic is List && profilePic.isNotEmpty) {
        final first = profilePic.first;
        if (first is Map) {
          profilePicStr = first['uri']?.toString();
        } else {
          profilePicStr = first?.toString();
        }
      } else if (profilePic is Map) {
        profilePicStr = profilePic['uri']?.toString();
      }

      final blockedValue = json['blockedCurrentUser'];
      bool blocked = false;
      int rawBlocked = 0;
      if (blockedValue is bool) {
        blocked = blockedValue;
        rawBlocked = blocked ? 1 : 0;
      } else if (blockedValue is int) {
        blocked = blockedValue != 0;
        rawBlocked = blockedValue;
      } else if (blockedValue is String) {
        rawBlocked = int.tryParse(blockedValue) ?? 0;
        blocked = rawBlocked != 0;
      }

      return ChatMember(
        id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
        username: json['username']?.toString() ?? '',
        firstName: '',
        lastName: '',
        profilePictureUri: profilePicStr,
        lastSeenAt: json['lastSeenAt']?.toString(),
        memberSince: json['memberSince']?.toString(),
        isOnline: isOnline,
        blockedCurrentUser: blocked,
        rawBlockedStatus: rawBlocked,
      );
    } catch (e) {
      // Return default but could also rethrow with context
      return ChatMember.defaultObj();
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'username': username,
        'first_name': firstName,
        'last_name': lastName,
        'profile_pic': profilePictureUri,
        'last_seen_at': lastSeenAt,
        'member_since': memberSince,
        'is_online': isOnline,
        'blockedCurrentUser': blockedCurrentUser,
      };

  ChatMember copyWith({
    int? id,
    String? username,
    String? firstName,
    String? lastName,
    String? profilePictureUri,
    String? lastSeenAt,
    String? memberSince,
    bool? isOnline,
    bool? blockedCurrentUser,
  }) =>
      ChatMember(
        id: id ?? this.id,
        username: username ?? this.username,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        profilePictureUri: profilePictureUri ?? this.profilePictureUri,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        memberSince: memberSince ?? this.memberSince,
        isOnline: isOnline ?? this.isOnline,
        blockedCurrentUser: blockedCurrentUser ?? this.blockedCurrentUser,
      );

  /// Converts this [ChatMember] to a [UserInfo] object.
  UserInfo toUserInfo() {
    return UserInfo(
      id: id,
      username: username,
      profilePictureUri: profilePictureUri,
      memberSince: memberSince,
      lastSeenAt: lastSeenAt,
      isOnlineVisibilityActivated: isOnline,
    );
  }
}
