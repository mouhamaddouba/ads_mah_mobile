import 'package:ads_mah_mobile/app/core/extensions/datetime_extensions.dart';

import '../../../auth/domain/entities/auth_user_data.dart';

final class SettingsComparisonUtils {
  const SettingsComparisonUtils._();

  static bool isEqualAccountInformation({
    required AuthUserData first,
    required AuthUserData second,
  }) =>
      first.personalTitle == second.personalTitle &&
      first.firstName == second.firstName &&
      first.lastName == second.lastName &&
      first.username == second.username &&
      first.dateOfBirth.isEqual(second.dateOfBirth) &&
      first.bio == second.bio;
}