import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/notification_details_controller_provider.dart';
import 'widgets/views/notification_details_image_view.dart';
import 'widgets/views/notification_details_info_view.dart';

class NotificationDetailsContent extends ConsumerWidget {
  const NotificationDetailsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      notificationDetailsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info
            NotificationDetailsInfoView(),

            // Space
            Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Image
            NotificationDetailsImageView(),
          ],
        ),
      ),
    );
  }
}
