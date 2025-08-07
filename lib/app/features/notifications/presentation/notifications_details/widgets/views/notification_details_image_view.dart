import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import '../../providers/notification_details_controller_provider.dart';

class NotificationDetailsImageView extends ConsumerWidget {
  const NotificationDetailsImageView({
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

    if (notification.image == null) {
      return SizedBox.shrink();
    }

    final path = notification.image!.fullUrl.toPublicUploadsUrl;

    return AppImageWidget(
      path: path,
      width: double.infinity,
      height: AppDimensions.height400,
      isRounded: true,
      radius: AppDimensions.radius08,
      disablePreview: false,
      fit: BoxFit.cover,
      fileWithPlaceholder: false,
    );
  }
}
