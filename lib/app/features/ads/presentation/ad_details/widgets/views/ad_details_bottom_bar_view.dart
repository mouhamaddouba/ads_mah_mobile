import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';
import 'ad_details_bottom_bar_favorite_view.dart';

class AdDetailsBottomBarView extends ConsumerWidget {
  const AdDetailsBottomBarView({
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

    final isLoadingAdDetailsViewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final isFetchingChat = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isFetchingChat,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final adImages = viewModel.data.images;
    final adFirstImageUri = adImages?.firstOrNull?.uri;
    final title = viewModel.data.title!;

    final currentUser = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.currentUser,
      ),
    );

    final isCurrentUserAd = viewModel.data.user?.id! == currentUser?.id;

    return AppContainerWidget(
      shadowTop: true,
      height: AppDimensions.height70,
      child: () {
        // Manage my ad
        if (!isLoadingAdDetailsViewModel && isCurrentUserAd) {
          return AppButtonWidget(
            text: context.localization.manage,
            isGradient: false,
            isBordered: true,
            borderColor: context.theme.colorScheme.onSurface,
            color: AppColors.transparent,
            textColor: context.theme.colorScheme.onSurface,
            fontWeight: FontWeight.w400,
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppDimensions.marginOrPadding10,
            ),
            onPressed: () {
              final controller = ref.read(
                adDetailsControllerProvider.notifier,
              );
              controller.toMyAds();
            },
          ).addMargin(
            bottom: AppDimensions.marginOrPadding10,
            end: AppDimensions.marginOrPadding10,
          );
        }

        return Row(
          children: [
            // Image
            AppSkeletonizerWidget(
              isLoading: isLoadingAdDetailsViewModel,
              child: AppImageWidget(
                path: adFirstImageUri ?? appAssets.ad,
                width: AppDimensions.width70,
                height: AppDimensions.height50,
                fit: BoxFit.cover,
                isRounded: true,
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Title
            Expanded(
              child: AppSkeletonizerWidget(
                isLoading: isLoadingAdDetailsViewModel,
                child: AppTextWidget(
                  title,
                  maxLines: 1,
                ),
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Message
            if (!isLoadingAdDetailsViewModel)
              AppButtonWidget(
                text: isFetchingChat ? '' : context.localization.message,
                icon: isFetchingChat
                    ? AppProgressWidget(
                        size: AppDimensions.spinSize24,
                        color: context.theme.colorScheme.onPrimary,
                      )
                    : null,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding10,
                ),
                onPressed: () {
                  final controller = ref.read(
                    adDetailsControllerProvider.notifier,
                  );
                  controller.onMessagePressed();
                },
              ),

            // Space
            if (!isLoadingAdDetailsViewModel)
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

            // Favorite
            if (!isLoadingAdDetailsViewModel) const AdDetailsBottomBarFavoriteView(),
          ],
        );
      }(),
    );
  }
}
