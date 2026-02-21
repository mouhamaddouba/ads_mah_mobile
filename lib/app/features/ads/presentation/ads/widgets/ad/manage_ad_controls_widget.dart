import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/routing/ads_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_status_enum.dart';
import '../../providers/ad_widget_view_model_provider.dart';
import '../../providers/ads_controller_provider.dart';
import '../views/manage_controls/ads_manage_controls_delete_view.dart';

class ManageAdControlsWidget extends ConsumerWidget {
  const ManageAdControlsWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );
    final id = viewModel.data.id!;
    final status = viewModel.data.status!;

    final isTogglingAdStatus = ref.watch(
      adsControllerProvider.select(
        (value) => value.isAdBeingStatusToggled(
          id: id,
        ),
      ),
    );

    final isAdBeingDeleted = ref.watch(
      adsControllerProvider.select(
        (value) => value.isAdBeingDeleted(
          id: id,
        ),
      ),
    );

    final isLoading = isTogglingAdStatus || isAdBeingDeleted;

    // Loading
    if (isLoading) {
      return const AppProgressWidget();
    }

    return Column(
      children: [
        // Sell faster
        if (status == AdStatusEnum.published)
          GestureDetector(
            child: AppButtonWidget(
              text: context.localization.sellFaster,
              isGradient: false,
              onPressed: () {
                context.adsToAdBoosts(
                  adId: id,
                );
              },
            ).addMargin(
              bottom: AppDimensions.marginOrPadding10,
            ),
          ),

        // Toggle status
        if (status != AdStatusEnum.draft)
          GestureDetector(
            child: AppButtonWidget(
              text: status == AdStatusEnum.published ? context.localization.temporarilyPausePublication : context.localization.resumePublication,
              isGradient: false,
              color: status == AdStatusEnum.published ? context.theme.colorScheme.secondary : context.theme.colorScheme.primary,
              textColor: status == AdStatusEnum.published ? context.theme.colorScheme.onSurface : context.theme.colorScheme.onPrimary,
              onPressed: () async {
                final controller = ref.read(
                  adsControllerProvider.notifier,
                );
                await controller.toggleAdsStatuses(
                  ads: [
                    viewModel.data,
                  ],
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
            ).addMargin(
              bottom: AppDimensions.marginOrPadding10,
            ),
          ),

        // Edit
        if (status == AdStatusEnum.published)
          GestureDetector(
            child: AppButtonWidget(
              text: context.localization.edit,
              isGradient: false,
              color: context.theme.colorScheme.secondary,
              textColor: context.theme.colorScheme.onSurface,
              onPressed: () async {
                final controller = ref.read(
                  adsControllerProvider.notifier,
                );
                await controller.editAd(
                  ad: viewModel.data,
                  onSuccess: (
                    String message,
                  ) async {},
                  onFailure: (
                    String message,
                    DialogTypeEnum dialogTypeEnum,
                  ) async {},
                );
              },
            ).addMargin(
              bottom: AppDimensions.marginOrPadding10,
            ),
          ),

        // Finish ad
        if (status == AdStatusEnum.draft)
          GestureDetector(
            child: AppButtonWidget(
              text: context.localization.finishAd,
              isGradient: false,
              onPressed: () async {
                final controller = ref.read(
                  adsControllerProvider.notifier,
                );
                await controller.finishDraftAd(
                  ad: viewModel.data,
                  onSuccess: (
                    String message,
                  ) async {},
                  onFailure: (
                    String message,
                    DialogTypeEnum dialogTypeEnum,
                  ) async {},
                );
              },
            ).addMargin(
              bottom: AppDimensions.marginOrPadding10,
            ),
          ),

        // Delete
        GestureDetector(
          child: AppButtonWidget(
            text: context.localization.delete,
            isGradient: false,
            color: context.theme.colorScheme.secondary,
            textColor: context.theme.colorScheme.error,
            onPressed: () async {
              await context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                content: const AdsManageControlsDeleteView(),
                onOk: () async {
                  context.pop();

                  final controller = ref.read(
                    adsControllerProvider.notifier,
                  );
                  await controller.deleteAds(
                    ads: [
                      viewModel.data,
                    ],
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
          ),
        ),
      ],
    );
  }
}
