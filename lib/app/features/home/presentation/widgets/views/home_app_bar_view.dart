import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_drawer_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_sliver_app_bar_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/home_controller_provider.dart';
import 'home_actions_view.dart';

class HomeAppBarView extends ConsumerWidget {
  final void Function() openDrawer;
  final ScrollController? scrollController;

  const HomeAppBarView({
    super.key,
    required this.openDrawer,
    required this.scrollController,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isGuest = ref.watch(
      homeControllerProvider.select(
        (value) => value.isGuest,
      ),
    );

    final appAssets = ref.watch(
      appAssetsProvider,
    );

    return AppSliverAppBarWidget(
      scrollController: scrollController,
      // expandedBarHeight: AppDimensions.height140,
      expandedBarHeight: AppDimensions.zero,
      flexibleSpaceBarWidget: AppContainerWidget(
        color: context.theme.colorScheme.primary,
        padding: EdgeInsetsDirectional.only(
          start: AppDimensions.marginOrPadding16,
          top: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
          bottom: AppDimensions.marginOrPadding16,
        ),
        radiusTopStart: false,
        radiusTopEnd: false,
        // child: Align(
        //   alignment: AlignmentDirectional.bottomCenter,
        //   child: HomeSearchFieldView(),
        // ),
      ),
      prefixBuilder: (
        Color? actionBackgroundColor,
        Color? actionColor,
      ) {
        return AppDrawerWidget(
          openDrawer: openDrawer,
          backgroundColor: AppColors.transparent,
          color: context.theme.colorScheme.onPrimary,
        );
      },
      titleBuilder: (
        Color? actionBackgroundColor,
        Color? actionColor,
      ) {
        // if (isGuest) {
        // return AppTextWidget(
        //   context.localization.home,
        //   textAlign: TextAlign.start,
        //   textColor: context.theme.colorScheme.onPrimary,
        //   fontSize: context.theme.textTheme.titleLarge!.fontSize!,
        //   maxLines: 1,
        //   isExpanded: false,
        //   isFlexible: false,
        //   height: AppDimensions.height40,
        //   withBackground: true,
        //   backgroundColor: AppColors.transparent,
        //   backgroundHorizontalPadding: AppDimensions.marginOrPadding02,
        //   isCenterVertical: true,
        // );

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App logo
            AppContainerWidget(
              width: AppDimensions.width40,
              height: AppDimensions.width40,
              borderRadius: AppDimensions.radius40,
              color: context.theme.colorScheme.surface.applyOpacity(
                value: 0.7,
              ),
              child: AppImageWidget(
                path: appAssets.logoColored,
                width: AppDimensions.width30,
                height: AppDimensions.height30,
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // App name
            AppTextWidget(
              context.localization.appName,
              textAlign: TextAlign.center,
              textColor: context.theme.colorScheme.onPrimary,
              fontSize: AppDimensions.fontSize22,
              fontWeight: FontWeight.w800,
              maxLines: 1,
              height: AppDimensions.height40,
              isCenterVertical: true,
            ),
          ],
        );
        // }

        // Address
        // return HomeAppBarAddressView();
      },
      suffixBuilder: (
        Color? actionBackgroundColor,
        Color? actionColor,
      ) {
        return HomeActionsView();
      },
      title: null,
    );
  }
}