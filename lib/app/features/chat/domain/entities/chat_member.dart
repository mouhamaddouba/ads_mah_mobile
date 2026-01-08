/// Represents a chat member (user) in the chat system.
class ChatMember {
  final int id;
  final String username;
  final String firstName;
  final String lastName;
  final String? profilePictureUri;
  final String? lastSeenAt;
  final bool isOnline;

  const ChatMember({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.profilePictureUri,
    required this.lastSeenAt,
    required this.isOnline,
  });

  ChatMember.defaultObj()
    : this(
        id: 0,
        username: '',
        firstName: '',
        lastName: '',
        profilePictureUri: null,
        lastSeenAt: null,
        isOnline: false,
      );

  String get fullName => '$firstName $lastName'.trim();

  factory ChatMember.fromJson(
    Map<String, dynamic> json,
  ) => ChatMember(
    id: json['id'] as int,
    username: json['username'] as String? ?? '',
    firstName: json['first_name'] as String? ?? '',
    lastName: json['last_name'] as String? ?? '',
    profilePictureUri: json['profile_pic'] as String?,
    lastSeenAt: json['last_seen_at'] as String?,
    isOnline: json['is_online'] as bool? ?? false,
  );

  factory ChatMember.fromGraphQL(
    Map<String, dynamic> json,
  ) => ChatMember(
    id: int.tryParse(json['id'].toString()) ?? 0,
    username: json['username'] as String? ?? '',
    firstName: '', // GraphQL doesn't seem to provide these
    lastName: '',
    profilePictureUri: json['profilePic'] as String?,
    lastSeenAt: json['lastSeenAt'] as String?,
    isOnline: json['isOnline'] as bool? ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'username': username,
    'first_name': firstName,
    'last_name': lastName,
    'profile_pic': profilePictureUri,
    'last_seen_at': lastSeenAt,
    'is_online': isOnline,
  };

  ChatMember copyWith({
    int? id,
    String? username,
    String? firstName,
    String? lastName,
    String? profilePictureUri,
    String? lastSeenAt,
    bool? isOnline,
  }) => ChatMember(
    id: id ?? this.id,
    username: username ?? this.username,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    profilePictureUri: profilePictureUri ?? this.profilePictureUri,
    lastSeenAt: lastSeenAt ?? this.lastSeenAt,
    isOnline: isOnline ?? this.isOnline,
  );
}
