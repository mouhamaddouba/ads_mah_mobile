import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../ads_manage_controls_input_widget.dart';
import 'ads_manage_controls_delete_view.dart';

class AdsManageControlsDeleteInputView extends ConsumerWidget {
  const AdsManageControlsDeleteInputView({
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

    final isNotSelectedAdsBeingDeleted = ref.watch(
      adsControllerProvider.select(
        (value) => value
            .adsWithoutAdsBeingDeleted(
              specificAds: value.selectedAds,
            )
            .isNotNullOrEmpty,
      ),
    );

    final isEnabled = isAnyAdSelected && isNotSelectedAdsBeingDeleted;

    return AdsManageControlsInputWidget(
      icon: Icons.delete_outline_outlined,
      isEnabled: isEnabled,
      onTap: () async {
        await context.showAlertDialog(
          dialogTypeEnum: DialogTypeEnum.neutral,
          content: const AdsManageControlsDeleteView(),
          onOk: () async {
            context.pop();

            final controller = ref.read(
              adsControllerProvider.notifier,
            );
            await controller.deleteAllSelectedAds(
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
          onCancel: () {
            context.pop();
          },
        );
      },
    );
  }
}