import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final securityProtectionLevelColorProvider = Provider.family<Color, String>((
  Ref ref,
  String password,
) {
  return switch (password) {
    'a' => AppColors.red02,
    'b' => AppColors.yellow01,
    'c' => AppColors.green02,
    String() => throw UnimplementedError(),
  };
});