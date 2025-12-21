import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_image_widget.dart';
import 'app_text_widget.dart';

class AppNoDataFoundWidget extends ConsumerWidget {
  final String? image;
  final void Function()? onRefresh;

  const AppNoDataFoundWidget({
    super.key,
    this.image,
    this.onRefresh,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final image = this.image ?? appAssets.noDataDesert;

    return Column(
      spacing: AppDimensions.marginOrPadding10,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Tip
        AppTextWidget(
          context.localization.noDataFound,
          fontSize: AppDimensions.fontSize20,
        ),

        // Image
        // if (image != null && onRefresh != null)
        AppImageWidget(
          path: image,
          height: AppDimensions.height150,
          fit: BoxFit.fitWidth,
          // color: AppColors.primary,
        ),

        // Refresh
        AppTextWidget(
          context.localization.refresh,
          textColor: context.theme.colorScheme.primary,
          fontSize: context.theme.textTheme.titleMedium!.fontSize!,
          isFlexible: true,
          withBackground: true,
          onWidgetTap: onRefresh,
          suffix: onRefresh == null
              ? null
              : AppIconWidget(
                  iconData: Icons.refresh,
                  color: context.theme.colorScheme.primary,
                ),
        ),
      ],
    );
  }
}