import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'widgets/views/notifications_list_view.dart';
import 'widgets/views/notifications_type_topic_list_view.dart';

class NotificationsContent extends StatelessWidget {
  const NotificationsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Type topic list
        const NotificationsTypeTopicListView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Notifications list
        Expanded(
          child: NotificationsListView(),
        ),
      ],
    );
  }
}
