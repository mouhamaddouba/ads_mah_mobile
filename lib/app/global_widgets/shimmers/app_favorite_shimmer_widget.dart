import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shimmer/shimmer.dart';

class AppFavoriteShimmerWidget extends ConsumerWidget {
  const AppFavoriteShimmerWidget({
    super.key,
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
      child: const AppIconWidget(
        iconData: Icons.favorite,
        size: AppDimensions.iconSize28,
      ),
    );
  }
}
