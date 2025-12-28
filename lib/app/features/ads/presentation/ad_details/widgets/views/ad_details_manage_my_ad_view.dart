import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/ad_status_enum.dart';
import '../../../ads/widgets/views/manage_controls/ads_manage_controls_delete_view.dart';
import '../../providers/ad_details_controller_provider.dart';

class AdDetailsManageMyAdView extends ConsumerWidget {
  const AdDetailsManageMyAdView({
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
    final status = viewModel.data.status!;

    final isDoingManageAdOperation = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isDoingManageAdOperation,
      ),
    );

    return AppContainerWidget(
      width: double.infinity,
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      shadowBottom: true,
      shadowTop: true,
      shadowStart: true,
      shadowEnd: true,
      // border: Border.all(
      //   width: AppDimensions.borderWidth,
      //   color: AppColors.gray03,
      // ),
      child: Column(
        children: [
          // Manage my ad title
          AppTextWidget(
            context.localization.manageMyClassifiedAd,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.w800,
          ),

          // Divider
          const AppDividerWidget(
            color: AppColors.gray03,
            height: AppDimensions.marginOrPadding30,
          ),

          ...() {
            if (isDoingManageAdOperation) {
              return [
                const AppProgressWidget(),
              ];
            }

            return [
              // Toggle status
              AppTextWidget(
                status == AdStatusEnum.published
                    ? context.localization.temporarilyPauseAdPublication
                    : context.localization.resumeAdPublication,
                textColor: AppColors.gray10,
                fontWeight: FontWeight.w800,
                prefix: AppIconWidget(
                  iconData: status == AdStatusEnum.published
                      ? Icons.pause_circle_outlined
                      : Icons.play_arrow_outlined,
                  color: AppColors.gray10,
                ),
                withBackground: true,
                onWidgetTap: () async {
                  final controller = ref.read(
                    adDetailsControllerProvider.notifier,
                  );
                  await controller.toggleAdStatus(
                    onSuccess: (
                      String message,
                    ) async {
                      context.showToast(
                        message,
                      );
                    },
                    onFailure: (
                      String message,
                      DialogTypeEnum dialogTypeEnum,
                    ) async {},
                  );
                },
              ),

              // Edit ad
              if (status == AdStatusEnum.published)
                AppTextWidget(
                  context.localization.editAd,
                  textColor: AppColors.gray10,
                  fontWeight: FontWeight.w800,
                  prefix: AppIconWidget(
                    iconData: Icons.edit_outlined,
                    color: AppColors.gray10,
                  ),
                  withBackground: true,
                  onWidgetTap: () async {
                    final controller = ref.read(
                      adDetailsControllerProvider.notifier,
                    );
                    await controller.editAd();
                  },
                ).addMargin(
                  top: AppDimensions.marginOrPadding10,
                ),

              // Delete ad
              AppTextWidget(
                context.localization.deleteAd,
                // textColor: AppColors.red01,
                textColor: AppColors.gray10,
                fontWeight: FontWeight.w800,
                prefix: AppIconWidget(
                  iconData: Icons.delete_outlined,
                  // color: AppColors.red01,
                  color: AppColors.gray10,
                ),
                withBackground: true,
                onWidgetTap: () async {
                  await context.showAlertDialog(
                    dialogTypeEnum: DialogTypeEnum.neutral,
                    content: const AdsManageControlsDeleteView(),
                    onOk: () async {
                      context.pop();

                      final controller = ref.read(
                        adDetailsControllerProvider.notifier,
                      );
                      await controller.deleteAd(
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
                        ) async {},
                      );
                    },
                    onCancel: () {
                      context.pop();
                    },
                  );
                },
              ).addMargin(
                top: AppDimensions.marginOrPadding10,
              ),
            ];
          }(),
        ],
      ),
    );
  }
}