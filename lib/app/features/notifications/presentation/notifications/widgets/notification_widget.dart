import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notification_index_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/routing/notifications_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_list_tile_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class NotificationWidget extends ConsumerWidget {
  const NotificationWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      notificationIndexProvider,
    );

    final defaultPath = AppAssets.getInstance().logoColored;
    final viewModel = viewModels[index];
    final image = viewModel.data.image;
    final imageIsNull = image == null;

    final path = !imageIsNull ? viewModel.data.image!.fullUrl.toPublicUploadsUrl : defaultPath;

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: AppListTileWidget(
        title: viewModel.data.title,
        subtitle: viewModel.data.createdAt.toString().toDate(),
        prefix: AppImageWidget(
          path: path,
          width: AppDimensions.width50,
          height: AppDimensions.height50,
          disablePreview: imageIsNull,
          fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
        ),
        onTap: () {
          context.notificationsToNotificationDetails(
            id: viewModel.data.id,
          );
        },
      ),
    );
  }
}
