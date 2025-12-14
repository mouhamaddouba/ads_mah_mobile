import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/ad_status_enum.dart';
import '../../ads_manage_controls_input_widget.dart';

class AdsManageControlsPauseInputView extends ConsumerWidget {
  const AdsManageControlsPauseInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isAnyAdSelected = ref.watch(
      adsControllerProvider.select(
        (value) => value.isAnyAdSelected,
      ),
    );

    final isNotSelectedAdsRedundantStatusToggle = ref.watch(
      adsControllerProvider.select(
        (value) => value
            .adsWithoutRedundantStatusToggle(
              specificAds: value.selectedAds,
              multipleAdsNewStatus: AdStatusEnum.paused,
            )
            .isNotNullOrEmpty,
      ),
    );

    final isEnabled = isAnyAdSelected && isNotSelectedAdsRedundantStatusToggle;

    return AdsManageControlsInputWidget(
      icon: Icons.pause,
      isEnabled: isEnabled,
      onTap: () async {
        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        await controller.pauseAllSelectedAds(
          onFinish: (
            String message,
          ) async {
            context.showToast(
              message,
            );
          },
          onSuccess: (
            String message,
          ) async {},
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {},
        );
      },
    );
  }
}