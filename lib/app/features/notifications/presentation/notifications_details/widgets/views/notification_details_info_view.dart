import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/l10n/providers/is_rtl_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/notification_details_controller_provider.dart';

class NotificationDetailsInfoView extends ConsumerWidget {
  const NotificationDetailsInfoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final notification = ref.watch(
      notificationDetailsControllerProvider.select(
        (value) => value.notification,
      ),
    );

    final isRtl = ref.read(
      isRtlProvider,
    );

    return SizedBox(
      width: context.width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          AppTextWidget(
            notification.title ?? context.localization.notifications,
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleLarge!.color,
            fontWeight: FontWeight.w600,
            textDirection: notification.title?.textDirection,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding02,
          ),

          // Created at
          // AppTextWidget(
          //   notification.createdAt.toString().toDate(),
          //   fontSize: AppDimensions.fontSize14,
          //   textColor: context.theme.textTheme.titleMedium!.color,
          //   fontWeight: FontWeight.w300,
          //   textDirection: TextDirection.ltr,
          //   textAlign: isRtl ? TextAlign.end : TextAlign.start,
          // ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding04,
          ),

          // Content
          AppTextWidget(
            notification.description ?? context.localization.description,
            // notification.content,
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleMedium!.color,
            fontWeight: FontWeight.w500,
            // textDirection: notification.content.textDirection,
            textDirection: notification.description?.textDirection,
          ),
        ],
      ),
    );
  }
}