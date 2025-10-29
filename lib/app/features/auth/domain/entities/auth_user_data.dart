import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:intl/intl.dart';

import '../../core/values/enums/auth_personal_title_enum.dart';

DateTime? _parseStupidDate(
  String? date,
) {
  if (date == null) {
    return null;
  }

  final parsed = DateFormat(
    'dd/MM/yyyy',
  ).parseStrict(
    date,
  );

  return parsed;
}

class AuthUserData {
  final int id;
  final String email;
  final AuthPersonalTitleEnum personalTitle;
  final String firstName;
  final String lastName;
  final String username;
  final DateTime? dateOfBirth;
  final String createdAt;
  final String? deletedAt;
  final String? emailVerifiedAt;
  final String lastSeenAt;
  final String passwordUpdatedAt;
  final String updatedAt;
  final int unreadMessagesCount;
  final String bio;
  final String residenceLocation;
  final bool isOnlineVisible;
  final String password;
  final bool isTwoFactorAuthEnabled;
  final Media? profilePicture;

  bool get isEmailValid => AppValidationUtils.isEmailValid(
        email: email,
      );

  bool get isUsernameValid => AppValidationUtils.isUsernameValid(
        username: username,
      );

  bool get isFirstNameValid => AppValidationUtils.isFirstNameValid(
        firstName: firstName,
      );

  bool get isLastNameValid => AppValidationUtils.isLastNameValid(
        lastName: lastName,
      );

  bool get isDateOfBirthValid => dateOfBirth == null
      ? false
      : AppValidationUtils.isDateOfBirthValid(
          dateOfBirth: dateOfBirth!,
        );

  bool get isBioValid => AppValidationUtils.isBioValid(
        bio: bio,
      );

  bool get isResidenceLocationValid => AppValidationUtils.isResidenceLocationValid(
        residenceLocation: residenceLocation,
      );

  String get formattedDateOfBirth => dateOfBirth!.toUtc().toString().toDate(
        formatType: DateTimeTypeEnum.dateFormat06,
      );

  const AuthUserData({
    required this.id,
    required this.email,
    required this.personalTitle,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.dateOfBirth,
    required this.createdAt,
    required this.deletedAt,
    required this.emailVerifiedAt,
    required this.lastSeenAt,
    required this.passwordUpdatedAt,
    required this.updatedAt,
    required this.unreadMessagesCount,
    required this.bio,
    required this.residenceLocation,
    required this.isOnlineVisible,
    required this.password,
    required this.isTwoFactorAuthEnabled,
    required this.profilePicture,
  });

  AuthUserData.defaultObject()
      : this(
          id: 0,
          email: '',
          personalTitle: AuthPersonalTitleEnum.values.first,
          firstName: '',
          lastName: '',
          username: '',
          dateOfBirth: DateTime.now(),
          createdAt: '',
          deletedAt: null,
          emailVerifiedAt: null,
          lastSeenAt: '',
          passwordUpdatedAt: '',
          updatedAt: '',
          unreadMessagesCount: 0,
          bio: '',
          residenceLocation: '',
          isOnlineVisible: false,
          password: '',
          isTwoFactorAuthEnabled: false,
          profilePicture: null,
        );

  factory AuthUserData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthUserData(
        id: json['id'],
        email: json['email'],
        personalTitle: AuthPersonalTitleEnum.values.firstWhere(
          (element) => element.key == json['personal_title'],
        ),
        firstName: json['first_name'],
        lastName: json['last_name'],
        username: json['username'],
        dateOfBirth: _parseStupidDate(
          json['date_of_birth'] as String?,
        ),
        createdAt: json['created_at'],
        deletedAt: json['deleted_at'],
        emailVerifiedAt: json['email_verified_at'],
        lastSeenAt: json['last_seen_at'],
        passwordUpdatedAt: json['pwd_updated_at'],
        updatedAt: json['updated_at'],
        unreadMessagesCount: json['unread_messages_count'],
        bio: json['bio'],
        residenceLocation: json['address'],
        isOnlineVisible: json['is_online'],
        password: '',
        isTwoFactorAuthEnabled: json['mfa_required'],
        profilePicture: json['profile_pic'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'personal_title': personalTitle,
        'first_name': firstName,
        'last_name': lastName,
        'username': username,
        'date_of_birth': dateOfBirth,
        'created_at': createdAt,
        'deleted_at': deletedAt,
        'email_verified_at': emailVerifiedAt,
        'last_seen_at': lastSeenAt,
        'pwd_updated_at': passwordUpdatedAt,
        'updated_at': updatedAt,
        'unread_messages_count': unreadMessagesCount,
        'bio': bio,
        'address': residenceLocation,
        'is_online': isOnlineVisible,
        'password': password,
        'mfa_required': isTwoFactorAuthEnabled,
        'profile_pic': profilePicture,
      };

  AuthUserData copyWith({
    int? id,
    String? email,
    AuthPersonalTitleEnum? personalTitle,
    String? firstName,
    String? lastName,
    String? username,
    DateTime? dateOfBirth,
    String? createdAt,
    String? deletedAt,
    String? emailVerifiedAt,
    String? lastSeenAt,
    String? passwordUpdatedAt,
    String? updatedAt,
    int? unreadMessagesCount,
    String? bio,
    String? residenceLocation,
    bool? isOnlineVisible,
    String? password,
    bool? isTwoFactorAuthEnabled,
    Media? profilePicture,
  }) =>
      AuthUserData(
        id: id ?? this.id,
        email: email ?? this.email,
        personalTitle: personalTitle ?? this.personalTitle,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        username: username ?? this.username,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        createdAt: createdAt ?? this.createdAt,
        deletedAt: deletedAt ?? this.deletedAt,
        emailVerifiedAt: emailVerifiedAt ?? this.emailVerifiedAt,
        lastSeenAt: lastSeenAt ?? this.lastSeenAt,
        passwordUpdatedAt: passwordUpdatedAt ?? this.passwordUpdatedAt,
        updatedAt: updatedAt ?? this.updatedAt,
        unreadMessagesCount: unreadMessagesCount ?? this.unreadMessagesCount,
        bio: bio ?? this.bio,
        residenceLocation: residenceLocation ?? this.residenceLocation,
        isOnlineVisible: isOnlineVisible ?? this.isOnlineVisible,
        password: password ?? this.password,
        isTwoFactorAuthEnabled: isTwoFactorAuthEnabled ?? this.isTwoFactorAuthEnabled,
        profilePicture: profilePicture ?? this.profilePicture,
      );
}