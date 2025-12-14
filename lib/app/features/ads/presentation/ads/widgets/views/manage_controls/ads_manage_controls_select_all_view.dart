import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_custom_check_box_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/ads_controller_provider.dart';

class AdsManageControlsSelectAllView extends ConsumerWidget {
  const AdsManageControlsSelectAllView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isAllAdsSelected = ref.watch(
      adsControllerProvider.select(
        (value) => value.isAllAdsSelected,
      ),
    );

    return AppCustomCheckBoxWidget(
      width: AppDimensions.width30,
      height: AppDimensions.height30,
      iconSize: AppDimensions.iconSize20,
      value: isAllAdsSelected,
      onPressed: () {
        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        controller.toggleSelectAllAds();
      },
    );
  }
}