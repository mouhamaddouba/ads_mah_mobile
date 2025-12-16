import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/home/presentation/providers/home_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class HomePostAnAdView extends ConsumerWidget {
  const HomePostAnAdView({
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

    return AppContainerWidget(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: AppDimensions.marginOrPadding16,
      ),
      child: Stack(
        alignment: AlignmentDirectional.center,
        children: [
          // Image
          AppImageWidget(
            path: appAssets.ad,
            width: double.infinity,
            height: AppDimensions.height125,
            fit: BoxFit.cover,
            isRounded: true,
          ),

          // Text
          Column(
            children: [
              // Time for sales title
              AppTextWidget(
                context.localization.timeForSales,
                fontSize: AppDimensions.fontSize18,
                fontWeight: FontWeight.w800,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Publish an ad button
              IntrinsicWidth(
                child: AppButtonWidget(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: AppDimensions.marginOrPadding16,
                  ),
                  isGradient: false,
                  text: context.localization.publishAnAd,
                  onPressed: () {
                    final controller = ref.read(
                      homeControllerProvider.notifier,
                    );
                    controller.toPublishAd();
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}