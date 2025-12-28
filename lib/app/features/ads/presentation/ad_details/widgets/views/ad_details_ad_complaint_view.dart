import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/complaints/core/values/enums/complaint_target_type_enum.dart';
import 'package:ads_mah_mobile/app/features/complaints/presentation/complaints_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdDetailsAdComplaintView extends ConsumerWidget {
  const AdDetailsAdComplaintView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdDetailsViewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final viewModel = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final id = viewModel.data.id!;

    return Row(
      children: [
        // Icon
        AppIconWidget(
          iconData: Icons.flag_outlined,
          size: AppDimensions.iconSize20,
        ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

        // Action text
        IntrinsicWidth(
          child: AppTextWidget(
            context.localization.reportThisAd,
            isCenterVertical: true,
            withBackground: true,
            isChip: true,
            backgroundHorizontalPadding: AppDimensions.marginOrPadding10,
            backgroundVerticalPadding: AppDimensions.zero,
            onWidgetTap: () async {
              final controller = ref.read(
                adDetailsControllerProvider.notifier,
              );
              await controller.showComplaint(
                onStart: () async {
                  await context.showAlertDialog(
                    dialogTypeEnum: DialogTypeEnum.neutral,
                    onClose: () {},
                    content: ComplaintsView(
                      target: ComplaintTargetTypeEnum.ad,
                      adIdValue: id,
                    ),
                  );
                },
              );
            },
          ),
        ),

        // Button
        // AppButtonWidget(
        //   text: context.localization.reportThisAd,
        //   isGradient: false,
        //   padding: EdgeInsetsDirectional.symmetric(
        //     horizontal: AppDimensions.marginOrPadding10,
        //   ),
        //   onPressed: () async {
        //     final controller = ref.read(
        //       adDetailsControllerProvider.notifier,
        //     );
        //     await controller.showComplaint(
        //       onStart: () async {
        //         await context.showAlertDialog(
        //           dialogTypeEnum: DialogTypeEnum.neutral,
        //           onClose: () {},
        //           content: ComplaintsView(
        //             target: ComplaintTargetTypeEnum.ad,
        //             adIdValue: id,
        //           ),
        //         );
        //       },
        //     );
        //   },
        // ),
      ],
    );
  }
}