import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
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
    final isLoading = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding24,
      ),
      child: Column(
        children: [
          // Step title and order
          const PublishAdStepTitleAndOrderView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding50,
          ),

          // Steps container
          PublishAdStepsContainerView(),
        ],
      ),
    );
  }
}
