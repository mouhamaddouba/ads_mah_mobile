import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/complaints_controller_provider.dart';

class ComplaintsTextNavigationView extends ConsumerWidget {
  const ComplaintsTextNavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isSubmittingComplaint = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isSubmittingComplaint,
      ),
    );

    final isTextValid = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.isTextValid,
      ),
    );

    // Loading
    if (isSubmittingComplaint) {
      return const Center(
        child: AppProgressWidget(),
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
                complaintsControllerProvider.notifier,
              );
              controller.textBack();
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Send
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: context.localization.send,
            disabled: !isTextValid,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                complaintsControllerProvider.notifier,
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