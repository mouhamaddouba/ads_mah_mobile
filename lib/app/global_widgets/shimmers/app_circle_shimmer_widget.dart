import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shimmer/shimmer.dart';

class AppCircleShimmerWidget extends ConsumerWidget {
  final double diameter;
  final Color? color;

  const AppCircleShimmerWidget({
    super.key,
    required this.diameter,
    this.color,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDarkMode = ref.read(
      isDarkModeProvider,
    );

    return Shimmer.fromColors(
      baseColor: isDarkMode ? AppColors.baseShimmerDark : AppColors.baseShimmerLight,
      highlightColor: isDarkMode ? AppColors.highlightShimmerDark : AppColors.highlightShimmerLight,
      child: Container(
        height: diameter,
        width: diameter,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color ?? context.theme.colorScheme.surface,
        ),
      ),
    );
  }
}
