import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/themes/providers/is_dark_mode_provider.dart';

class AppRectangleShimmerWidget extends ConsumerWidget {
  final double height;
  final double? width;
  final double radius;
  final Color? color;

  const AppRectangleShimmerWidget({
    super.key,
    this.height = AppDimensions.height16,
    this.width,
    this.radius = AppDimensions.radius08,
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
        height: height,
        width: width,
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          borderRadius: BorderRadiusDirectional.circular(
            radius,
          ),
          color: color ?? context.theme.colorScheme.surface,
        ),
      ),
    );
  }
}
