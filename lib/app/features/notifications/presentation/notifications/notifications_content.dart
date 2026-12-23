import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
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
        AppSettleIn(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              context.localization.checkThisPageRegularlyToAlwaysStayUpToDate,
              style: TextStyle(fontSize: 14, height: 1.6, color: context.theme.colorScheme.onSurface.withValues(alpha: 0.55)),
            ),
          ).addPadding(
            start: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding16,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding20,
        ),

        // Notifications list
        const Expanded(
          child: NotificationsListView(),
        ),
      ],
    );
  }
}