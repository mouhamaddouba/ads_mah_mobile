import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../l10n/providers/app_localizations_provider.dart';
import '../core/values/constants/auth_constants.dart';

final authPasswordStrengthColorProvider = Provider.family<Color, String>((
  Ref ref,
  String password,
) {
  if (password.length <= AuthConstants.weakPasswordLength) return AppColors.red02;
  if (password.length <= AuthConstants.mediumPasswordLength) return AppColors.yellow01;
  return AppColors.green02;
});
