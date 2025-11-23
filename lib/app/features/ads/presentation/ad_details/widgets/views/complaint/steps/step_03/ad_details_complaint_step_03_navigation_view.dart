import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdDetailsComplaintStep03NavigationView extends ConsumerWidget {
  const AdDetailsComplaintStep03NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSendingComplaint = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isSendingComplaint,
      ),
    );

    final isComplaintAdditionalInfoValid = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isComplaintAdditionalInfoValid,
      ),
    );

    final isInputValid = isComplaintAdditionalInfoValid;

    if (isSendingComplaint) {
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
                adDetailsControllerProvider.notifier,
              );
              await controller.step03Back();
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Next (Submit)
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: context.localization.send,
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                adDetailsControllerProvider.notifier,
              );
              await controller.submitComplaint(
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
                  context.showToast(
                    message,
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