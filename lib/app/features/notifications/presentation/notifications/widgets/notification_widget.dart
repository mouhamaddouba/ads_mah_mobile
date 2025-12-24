import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/notification_widget_view_model_provider.dart';

class NotificationWidget extends ConsumerWidget {
  const NotificationWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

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

    final viewModel = ref.watch(
      notificationWidgetViewModelProvider,
    );

    // final index = ref.watch(
    //   notificationIndexProvider,
    // );

    final defaultPath = AppAssets.getInstance().logoColored;
    // final image = viewModel.data.image;
    final imageUrl = viewModel.data.imageUrl;
    final title = viewModel.data.title;
    final description = viewModel.data.description;
    final actionUrl = viewModel.data.actionUrl;

    // final imageIsNull = image == null;

    // final path = !imageIsNull ? viewModel.data.image!.fullUrl.toPublicUploadsUrl : defaultPath;

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: AppRippleWidget(
        highlightColor: AppColors.gray03.applyOpacity(
          value: AppConstants.opacity_02,
        ),
        child: Row(
          children: [
            // Image
            AppImageWidget(
              path: imageUrl ?? appAssets.ad,
              width: AppDimensions.width125,
              height: AppDimensions.height150,
              fit: BoxFit.cover,
              isRounded: true,
              radius: AppDimensions.radius08,
              // disablePreview: imageIsNull,
              // fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  AppTextWidget(
                    title ?? '',
                    fontWeight: FontWeight.w800,
                  ),

                  // Space
                  const Gap(
                    AppDimensions.marginOrPadding10,
                  ),

                  // Description
                  AppTextWidget(
                    description ?? '',
                  ),
                ],
              ),
            ),
          ],
        ),
        onTap: () {
          final controller = ref.read(
            notificationsControllerProvider.notifier,
          );
          controller.toUrl(
            url: actionUrl,
          );
        },
      ),
    );

    // return AppSkeletonizerWidget(
    //   isLoading: isLoading,
    //   child: AppListTileWidget(
    //     // title: viewModel.data.title,
    //     titleWidget: AppTextWidget(
    //       title ?? '',
    //       fontWeight: FontWeight.w800,
    //     ),
    //     // subtitle: viewModel.data.createdAt.toString().toDate(),
    //     subtitle: description ?? '',
    //     prefix: AppImageWidget(
    //       path: imageUrl ?? appAssets.ad,
    //       width: AppDimensions.width125,
    //       height: AppDimensions.height150,
    //       fit: BoxFit.cover,
    //       isRounded: true,
    //       radius: AppDimensions.radius08,
    //       // disablePreview: imageIsNull,
    //       // fit: imageIsNull ? BoxFit.contain : BoxFit.cover,
    //     ),
    //     onTap: () {
    //       // context.notificationsToNotificationDetails(
    //       //   id: viewModel.data.id,
    //       // );
    //     },
    //   ),
    // );
  }
}