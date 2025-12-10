import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'complaint/ad_details_complaint_steps_container_view.dart';

class AdDetailsAdComplaintView extends ConsumerWidget {
  const AdDetailsAdComplaintView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final viewModel = ref.read(
    //   adDetailsControllerProvider.select(
    //     (value) => value.viewModel,
    //   ),
    // );
    //
    // final title = viewModel.data.title!;

    return Row(
      children: [
        // Icon
        AppIconWidget(
          iconData: Icons.flag_outlined,
          // size: AppDimensions.iconSize30,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Button
        AppButtonWidget(
          text: context.localization.reportThisAd,
          isGradient: false,
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: AppDimensions.marginOrPadding10,
          ),
          onPressed: () async {
            final controller = ref.read(
              adDetailsControllerProvider.notifier,
            );
            await controller.showComplaint(
              onStart: () async {
                await context.showAlertDialog(
                  dialogTypeEnum: DialogTypeEnum.neutral,
                  onClose: () {},
                  content: const AdDetailsComplaintStepsContainerView(),
                );
              },
            );
          },
        ),
      ],
    );
  }
}