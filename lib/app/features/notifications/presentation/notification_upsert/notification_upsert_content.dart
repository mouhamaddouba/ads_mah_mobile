import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'widgets/views/notification_upsert_add_image_view.dart';
import 'widgets/views/notification_upsert_content_view.dart';
import 'widgets/views/notification_upsert_submit_view.dart';
import 'widgets/views/notification_upsert_title_field_view.dart';

class NotificationUpsertContent extends ConsumerWidget {
  const NotificationUpsertContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Title
                NotificationUpsertTitleFieldView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Content
                NotificationUpsertContentView(),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Add image
                NotificationUpsertAddImageView(),
              ],
            ),
          ),
        ),

        // Submit
        NotificationUpsertSubmitView().addMargin(
          bottom: AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
