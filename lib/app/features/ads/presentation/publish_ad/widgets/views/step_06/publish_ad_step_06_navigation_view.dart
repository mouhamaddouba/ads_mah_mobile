import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PublishAdStep06NavigationView extends ConsumerWidget {
  const PublishAdStep06NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isTitleValid = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.isTitleValid,
      ),
    );

    final mode = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.mode,
      ),
    );

    final isDescriptionValid = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.isDescriptionValid,
      ),
    );

    final isInputValid = isTitleValid && isDescriptionValid;

    final isUpsertingAd = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isUpsertingAd,
      ),
    );

    if (isUpsertingAd) {
      return const Center(
        child: AppProgressWidget(
          size: AppDimensions.circleSize44,
        ),
      );
    }

    return Row(
      children: [
        // Back
        Expanded(
          flex: 1,
          child: AppButtonWidget(
            text: context.localization.back,
            textColor: context.theme.colorScheme.onSurface,
            color: context.theme.colorScheme.secondary,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                publishAdControllerProvider.notifier,
              );
              await controller.step06Back();
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Publish / Edit / Finish
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: switch (mode) {
              PublishAdModeEnum.create => context.localization.publish,
              PublishAdModeEnum.edit => context.localization.saveChanges,
              PublishAdModeEnum.draftFinish => context.localization.publish,
            },
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                publishAdControllerProvider.notifier,
              );
              await controller.step06Next(
                onSuccess: (
                  String message,
                ) async {
                  context.pop();

                  context.showToast(
                    message,
                  );
                },
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
