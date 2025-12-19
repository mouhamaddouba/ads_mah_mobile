import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'widgets/views/notifications_list_view.dart';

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
        // const NotificationsTypeTopicListView(),

        // Tip
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.checkThisPageRegularlyToAlwaysStayUpToDate,
          ),
        ).addPadding(
          start: AppDimensions.marginOrPadding16,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Notifications list
        const Expanded(
          child: NotificationsListView(),
        ),
      ],
    );
  }
}