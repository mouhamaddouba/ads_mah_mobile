import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_validation_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/date_time_type_enum.dart';
import 'package:intl/intl.dart';

import '../../core/values/enums/auth_personal_title_enum.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/domain/entities/location_models.dart';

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
  final DateTime passwordUpdatedAt;
  final String updatedAt;
  final int unreadMessagesCount;
  final String bio;
  final String residenceLocation;
  final bool isOnlineVisible;
  final bool isTwoFactorAuthEnabled;
  final String? profilePictureUri;
  final List<int>? blockedUserIds;
  final LocationGovernorate? governorate;

  final LocationCity? city;
  final LocationArea? area;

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
    required this.isTwoFactorAuthEnabled,
    required this.profilePictureUri,
    this.blockedUserIds,
    this.governorate,
    this.city,
    this.area,
  });

  AuthUserData.defaultObj()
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
          passwordUpdatedAt: DateTime.now(),
          updatedAt: '',
          unreadMessagesCount: 0,
          bio: '',
          residenceLocation: '',
          isOnlineVisible: false,
          isTwoFactorAuthEnabled: false,
          profilePictureUri: null,
          blockedUserIds: const [],
          governorate: null,
          city: null,
          area: null,
        );

  bool get isUsernameValid => AppValidationUtils.isUsernameValid(
        username: username,
      );

  bool get isEmailValid => AppValidationUtils.isEmailValid(
        email: email,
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

  String? get profilePictureFullUrl {
    if (profilePictureUri.isNullOrEmpty) {
      return null;
    }

    return '${AppUrls.serverUrl}/storage/$profilePictureUri';
  }

  static String passwordUpdatedAtCustomFormatFromNow() {
    final formatted = DateFormat(
      'yyyy-MM-dd HH:mm:ss',
    ).format(
      DateTime.now(),
    );
    return formatted;
  }

  static DateTime? _parseStupidDate(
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

  static DateTime? _parseStupidDateTime(
    String? date,
  ) {
    if (date == null) {
      return null;
    }

    final format = DateFormat(
      "yyyy-MM-dd HH:mm:ss",
    );
    final parsed = format.parse(
      date,
    );

    return parsed;
  }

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
        dateOfBirth: DateTime.tryParse(
              json['date_of_birth'] as String? ?? '',
            ) ??
            _parseStupidDate(
              json['date_of_birth'] as String?,
            ),
        createdAt: json['created_at'],
        deletedAt: json['deleted_at'],
        emailVerifiedAt: json['email_verified_at'],
        lastSeenAt: json['last_seen_at'],
        passwordUpdatedAt: DateTime.tryParse(
              json['pwd_updated_at'] as String? ?? '',
            ) ??
            _parseStupidDateTime(
              json['pwd_updated_at'] as String?,
            ) ??
            DateTime.now(),
        updatedAt: json['updated_at'],
        unreadMessagesCount: json['unread_messages_count'],
        bio: json['bio'] ?? '',
        residenceLocation: json['address'] ?? '',
        isOnlineVisible: json['is_online'],
        isTwoFactorAuthEnabled: json['mfa_required'],
        profilePictureUri: json['profile_pic'] as String?,
        blockedUserIds: (json['blocked_users'] as List?)
                ?.map(
                  (e) => int.tryParse(e is Map ? (e['id']?.toString() ?? '0') : e.toString()) ?? 0,
                )
                .toList() ??
            [],
        governorate: json['governorate'] is Map<String, dynamic> ? LocationGovernorate.fromJson(json['governorate'] as Map<String, dynamic>) : null,
        city: json['city'] is Map<String, dynamic> ? LocationCity.fromJson(json['city'] as Map<String, dynamic>) : null,
        area: json['area'] is Map<String, dynamic> ? LocationArea.fromJson(json['area'] as Map<String, dynamic>) : null,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'personal_title': personalTitle.key,
        'first_name': firstName,
        'last_name': lastName,
        'username': username,
        'date_of_birth': dateOfBirth.toString(),
        'created_at': createdAt,
        'deleted_at': deletedAt,
        'email_verified_at': emailVerifiedAt,
        'last_seen_at': lastSeenAt,
        'pwd_updated_at': passwordUpdatedAt.toString(),
        'updated_at': updatedAt,
        'unread_messages_count': unreadMessagesCount,
        'bio': bio,
        'address': residenceLocation,
        'is_online': isOnlineVisible,
        'mfa_required': isTwoFactorAuthEnabled,
        'profile_pic': profilePictureUri,
        'blocked_users': blockedUserIds,
        'governorate': governorate?.toJson(),
        'city': city?.toJson(),
        'area': area?.toJson(),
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
    DateTime? passwordUpdatedAt,
    String? updatedAt,
    int? unreadMessagesCount,
    String? bio,
    String? residenceLocation,
    bool? isOnlineVisible,
    bool? isTwoFactorAuthEnabled,
    String? profilePictureUri,
    List<int>? blockedUserIds,
    LocationGovernorate? governorate,
    LocationCity? city,
    LocationArea? area,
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
        isTwoFactorAuthEnabled: isTwoFactorAuthEnabled ?? this.isTwoFactorAuthEnabled,
        profilePictureUri: profilePictureUri ?? this.profilePictureUri,
        blockedUserIds: blockedUserIds ?? this.blockedUserIds,
        governorate: governorate ?? this.governorate,
        city: city ?? this.city,
        area: area ?? this.area,
      );
}
