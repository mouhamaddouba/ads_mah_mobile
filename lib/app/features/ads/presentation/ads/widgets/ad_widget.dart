import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ad_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_controller_provider.dart';

class AdWidget extends ConsumerWidget {
  const AdWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final index = ref.watch(
      adIndexProvider,
    );

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];
    final id = viewModel.data.id;

    return Column(
      children: [
        // Publisher user
        Row(
          children: [
            // Image
            AppIconWidget(
              iconData: Icons.person,
              size: 20,
              color: AppColors.white01,
              withBackground: true,
              backgroundSize: 30,
              backgroundColor: AppColors.gray00,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Username
            AppTextWidget(
              'UsernamePlaceholder',
            ),
          ],
        ),

        // Image and controls
        // AppImageWidget(
        //   // path: image.path,
        //   fit: BoxFit.cover,
        //   width: AppDimensions.width150,
        //   height: AppDimensions.height150,
        //   isRounded: true,
        // ),

        // Title

        // Price

        // Location

        // Publish time
      ],
    );
  }
}