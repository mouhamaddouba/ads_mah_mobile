class UserInfo {
  final int? id;
  final String? username;
  final String? createdAt;
  final String? lastSeenAt;
  final String? bio;
  final String? residenceLocation;
  final String? profilePictureUri;

  const UserInfo({
    required this.id,
    required this.username,
    required this.createdAt,
    required this.lastSeenAt,
    required this.bio,
    required this.residenceLocation,
    required this.profilePictureUri,
  });

  const UserInfo.defaultObj()
      : this(
          id: null,
          username: null,
          createdAt: null,
          lastSeenAt: null,
          bio: null,
          residenceLocation: null,
          profilePictureUri: null,
        );

  UserInfo copyWith({
    int? id,
    String? username,
    String? createdAt,
    String? lastSeenAt,
    String? bio,
    String? residenceLocation,
    String? profilePictureUri,
  }) =>
      UserInfo(
        id: id ?? this.id,
        username: username ?? this.username,
        createdAt: createdAt ?? this.createdAt,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        bio: bio ?? this.bio,
        residenceLocation: residenceLocation ?? this.residenceLocation,
        profilePictureUri: profilePictureUri ?? this.profilePictureUri,
      );
}