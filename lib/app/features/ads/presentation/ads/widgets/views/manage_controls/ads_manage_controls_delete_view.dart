import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/ad_widget_view_model_provider.dart';
import '../../../providers/ads_controller_provider.dart';

class AdsManageControlsDeleteView extends ConsumerWidget {
  const AdsManageControlsDeleteView({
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

    return Column(
      children: [
        // Image
        AppImageWidget(
          path: appAssets.question,
          width: AppDimensions.width100,
          height: AppDimensions.height100,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Tip
        AppTextWidget(
          context.localization.thisProcessIsIrreversibleAreYouSureYouWantToProceed,
        ),
      ],
    );
  }
}