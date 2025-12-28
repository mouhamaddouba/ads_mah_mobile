import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

class AdDetailsAdLocationChipView extends ConsumerWidget {
  const AdDetailsAdLocationChipView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    final location = viewModel.data.location!;

    return AppTextWidget(
      location,
      fontSize: AppDimensions.fontSize14,
      fontWeight: FontWeight.w600,
      isChip: true,
      withBackground: true,
      backgroundColor: AppColors.blue04,
      backgroundHorizontalPadding: AppDimensions.marginOrPadding10,
      prefix: AppIconWidget(
        // iconData: Icons.my_location,
        iconPath: appAssets.location,
        size: AppDimensions.iconSize18,
      ),
      isFlexible: true,
    );
  }
}