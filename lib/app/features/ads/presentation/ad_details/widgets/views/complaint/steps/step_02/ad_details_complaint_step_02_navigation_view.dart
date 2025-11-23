import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdDetailsComplaintStep02NavigationView extends ConsumerWidget {
  const AdDetailsComplaintStep02NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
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
              await controller.step02Back();
            },
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Next
        Expanded(
          flex: 2,
          child: AppButtonWidget(
            text: context.localization.next,
            // disabled: ,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                adDetailsControllerProvider.notifier,
              );
              await controller.step02Next();
            },
          ),
        ),
      ],
    );
  }
}