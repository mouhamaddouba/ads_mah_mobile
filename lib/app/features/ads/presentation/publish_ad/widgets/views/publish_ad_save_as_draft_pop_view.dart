import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/publish_ad_controller_provider.dart';

class PublishAdSaveAsDraftPopView extends ConsumerWidget {
  const PublishAdSaveAsDraftPopView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isUpsertingAd = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isUpsertingAd,
      ),
    );

    return Column(
      children: [
        // Tip
        AppTextWidget(
          context.localization.doYouReallyWishToCancelPublishing,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.w800,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Tip
        AppTextWidget(
          context.localization.youCanSaveYourClassifiedAdAsADraftAndFinishItLaterThroughMyAdsPageWheneverYouWantDoYouWishToDoSo,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Controls
        isUpsertingAd
            ? const AppProgressWidget()
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Exit
                  AppButtonWidget(
                    text: context.localization.exitWithoutSaving,
                    color: context.theme.colorScheme.secondary,
                    textColor: context.theme.colorScheme.onSurface,
                    isGradient: false,
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: AppDimensions.marginOrPadding10,
                    ),
                    onPressed: () async {
                      context.pop();
                      context.pop();
                    },
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding10,
                  ),

                  // Save as draft
                  AppButtonWidget(
                    text: context.localization.saveAsDraft,
                    padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: AppDimensions.marginOrPadding10,
                    ),
                    onPressed: () async {
                      final controller = ref.read(
                        publishAdControllerProvider.notifier,
                      );
                      await controller.saveAsDraft(
                        onSuccess: (
                          String message,
                        ) async {
                          context.pop();
                          context.pop();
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
                ],
              ),
      ],
    );
  }
}
