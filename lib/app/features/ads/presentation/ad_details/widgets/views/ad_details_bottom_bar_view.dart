import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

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

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final adImages = viewModel.data.images;
    // final adFirstImageUri = adImages?.first.uri;
    final title = viewModel.data.title!;

    // TODO: After fixing user getter not having to call it each time from api
    // final authService = ref.read(
    //   authServiceProvider,
    // );
    final isCurrentUserAd = false;
    // viewModel.data.username! == authService.user.username;

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdDetailsViewModel,
      child: AppContainerWidget(
        shadowTop: true,
        height: AppDimensions.height70,
        child: () {
          if (isCurrentUserAd) {
            return AppButtonWidget(
              text: context.localization.manageMyClassifiedAd,
              isGradient: false,
              isBordered: true,
              borderColor: context.theme.colorScheme.onSurface,
              color: AppColors.transparent,
              textColor: context.theme.colorScheme.onSurface,
              fontWeight: FontWeight.w400,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding10,
              ),
              onPressed: () {},
            ).addMargin(
              bottom: AppDimensions.marginOrPadding10,
              end: AppDimensions.marginOrPadding10,
            );
          }

          return Row(
            children: [
              // Image
              AppImageWidget(
                path: adImages == null ? appAssets.ad : adImages.first.uri,
                width: AppDimensions.width70,
                height: AppDimensions.height50,
                fit: BoxFit.cover,
                isRounded: true,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Title
              Expanded(
                child: AppTextWidget(
                  title,
                  maxLines: 1,
                ),
              ),

              // Spacer
              // const Spacer(),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Message
              AppButtonWidget(
                text: context.localization.message,
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding10,
                ),
                isGradient: false,
                onPressed: () {},
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Favorite
              AppIconWidget(
                // Maybe change to app icon button widget or button widget with icon
                iconData: Icons.favorite_outline,
                withBackground: true,
                backgroundColor: AppColors.fillingSecondary,
                color: context.theme.colorScheme.onSurface,
                enableBackgroundColor: true,
                size: AppDimensions.iconSize24,
                backgroundSize: AppDimensions.iconSize50,
                onTap: () {},
              ),
            ],
          );
        }(),
      ),
    );
  }
}