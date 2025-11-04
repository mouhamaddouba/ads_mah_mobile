import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/views/publish_ad_step_title_and_order_view.dart';
import 'widgets/views/publish_ad_steps_container_view.dart';

class PublishAdContent extends ConsumerWidget {
  const PublishAdContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingCategories = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isLoadingCategories,
      ),
    );

    if (isLoadingCategories) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    return ListView(
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding24,
      ),
      children: [
        // Step title and order
        const PublishAdStepTitleAndOrderView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding50,
        ),

        // Steps container
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? child,
          ) {
            final controller = ref.read(
              publishAdControllerProvider.notifier,
            );
            controller.updateStep(
              step: PublishAdStepEnum.values.first,
            );

            return PublishAdStepsContainerView();
          },
        ),
      ],
    );
  }
}