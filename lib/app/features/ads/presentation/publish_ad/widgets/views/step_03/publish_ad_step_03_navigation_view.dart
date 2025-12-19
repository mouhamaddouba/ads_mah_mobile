import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PublishAdStep03NavigationView extends ConsumerWidget {
  const PublishAdStep03NavigationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final images = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.images,
      ),
    );

    final isAtLeastOneImageSelected = images.isNotNullOrEmpty;

    final isInputValid = isAtLeastOneImageSelected;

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
              await controller.step03Back();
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
            disabled: !isInputValid,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                publishAdControllerProvider.notifier,
              );
              await controller.step03Next();
            },
          ),
        ),
      ],
    );
  }
}