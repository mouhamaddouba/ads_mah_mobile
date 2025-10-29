import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';

import '../../core/values/enums/auth_personal_title_enum.dart';

class AuthUserData {
  final int id;
  final String email;
  final AuthPersonalTitleEnum personalTitle;
  final String firstName;
  final String lastName;
  final String username;
  final DateTime? dateOfBirth;
  final DateTime createdAt;
  final DateTime? deletedAt;
  final DateTime? emailVerifiedAt;
  final DateTime lastSeenAt;
  final DateTime passwordUpdatedAt;
  final DateTime updatedAt;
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
          createdAt: DateTime.now(),
          deletedAt: null,
          emailVerifiedAt: null,
          lastSeenAt: DateTime.now(),
          passwordUpdatedAt: DateTime.now(),
          updatedAt: DateTime.now(),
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
        personalTitle: json['personalTitle'],
        firstName: json['firstName'],
        lastName: json['lastName'],
        username: json['username'],
        dateOfBirth: json['dateOfBirth'],
        createdAt: json['createdAt'],
        deletedAt: json['deletedAt'],
        emailVerifiedAt: json['emailVerifiedAt'],
        lastSeenAt: json['lastSeenAt'],
        passwordUpdatedAt: json['passwordUpdatedAt'],
        updatedAt: json['updatedAt'],
        unreadMessagesCount: json['unreadMessagesCount'],
        bio: json['bio'],
        residenceLocation: json['residenceLocation'],
        isOnlineVisible: json['isOnlineVisible'],
        password: json['password'],
        isTwoFactorAuthEnabled: json['isTwoFactorAuthEnabled'],
        profilePicture: json['profilePicture'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'personalTitle': personalTitle,
        'firstName': firstName,
        'lastName': lastName,
        'username': username,
        'dateOfBirth': dateOfBirth,
        'createdAt': createdAt,
        'deletedAt': deletedAt,
        'emailVerifiedAt': emailVerifiedAt,
        'lastSeenAt': lastSeenAt,
        'passwordUpdatedAt': passwordUpdatedAt,
        'updatedAt': updatedAt,
        'unreadMessagesCount': unreadMessagesCount,
        'bio': bio,
        'residenceLocation': residenceLocation,
        'isOnlineVisible': isOnlineVisible,
        'password': password,
        'isTwoFactorAuthEnabled': isTwoFactorAuthEnabled,
        'profilePicture': profilePicture,
      };

  AuthUserData copyWith({
    int? id,
    String? email,
    AuthPersonalTitleEnum? personalTitle,
    String? firstName,
    String? lastName,
    String? username,
    DateTime? dateOfBirth,
    DateTime? createdAt,
    DateTime? deletedAt,
    DateTime? emailVerifiedAt,
    DateTime? lastSeenAt,
    DateTime? passwordUpdatedAt,
    DateTime? updatedAt,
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