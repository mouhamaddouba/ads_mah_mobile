import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/complaints_controller_provider.dart';

class ComplaintsReasonsNavigationView extends ConsumerWidget {
  const ComplaintsReasonsNavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final currentShownReasonParentId = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.currentShownReasonParentId,
      ),
    );

    final selectedReasonId = ref.watch(
      complaintsControllerProvider.select(
        (value) => value.selectedReasonId,
      ),
    );

    final isRoot = currentShownReasonParentId == null;

    return Row(
      children: [
        // Back
        if (!isRoot)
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
                controller.reasonsBack();
              },
            ),
          ),

        // Space
        if (!isRoot)
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Next
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: context.localization.next,
            disabled: selectedReasonId == null,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                complaintsControllerProvider.notifier,
              );
              controller.reasonsNext();
            },
          ),
        ),
      ],
    );
  }
}