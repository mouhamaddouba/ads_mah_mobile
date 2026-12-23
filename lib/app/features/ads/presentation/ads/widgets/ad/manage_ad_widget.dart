import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ad_status_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_widget_view_model_provider.dart';
import 'ad_check_box_widget.dart';
import 'ad_image_widget.dart';
import 'ad_price_widget.dart';
import 'ad_timestamp_widget.dart';
import 'ad_title_widget.dart';
import 'manage_ad_controls_widget.dart';
import 'manage_ad_stats_widget.dart';

class ManageAdWidget extends ConsumerWidget {
  const ManageAdWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.watch(
      adWidgetViewModelProvider,
    );

    final id = viewModel.data.id!;

    // final isWithSelection = ref.watch(
    //   adsControllerProvider.select(
    //     (value) => value.isWithSelection,
    //   ),
    // );

    final title = viewModel.data.title;
    final price = viewModel.data.price;
    final status = viewModel.data.status!;

    final scheme = Theme.of(context).colorScheme;
    return AppContainerWidget(
      color: scheme.surface,
      borderRadius: 24,
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: AppDimensions.marginOrPadding16,
        horizontal: AppDimensions.marginOrPadding10,
      ),
      border: Border.all(
        color: scheme.onSurface.withValues(alpha: 0.07),
      ),
      child: Column(
        children: [
          AppContainerWidget(
            padding: EdgeInsetsDirectional.zero,
            height: AppDimensions.height200,
            child: Row(
              children: [
                // Selection
                AdCheckBoxWidget(
                  id: id,
                ).addMargin(
                  end: AppDimensions.marginOrPadding10,
                ),

                // Ad image
                const AdImageWidget(),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      AdTitleWidget(
                        title: title,
                      ),

                      // Price
                      AdPriceWidget(
                        price: price,
                      ).addMargin(
                        top: AppDimensions.marginOrPadding04,
                      ),

                      // Draft chip
                      if (status == AdStatusEnum.draft)
                        AppTextWidget(
                          context.localization.draft,
                          isChip: true,
                          textColor: context.theme.colorScheme.onPrimary,
                          withBackground: true,
                          backgroundColor: context.theme.colorScheme.primary,
                          backgroundRadius: AppDimensions.radius05,
                        ).addMargin(
                          top: AppDimensions.marginOrPadding16,
                        ),

                      // Spacer
                      const Spacer(),

                      // Publish time
                      const AdTimestampWidget().addMargin(
                        bottom: AppDimensions.marginOrPadding04,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Divider
          AppDividerWidget(
            color: AppColors.gray03,
            top: AppDimensions.marginOrPadding24,
            bottom: AppDimensions.marginOrPadding24,
            indent: AppDimensions.marginOrPadding24,
            endIndent: AppDimensions.marginOrPadding24,
          ),

          // Controls
          const ManageAdControlsWidget(),

          // Divider
          if (status != AdStatusEnum.draft)
            AppDividerWidget(
              color: AppColors.gray03,
              top: AppDimensions.marginOrPadding24,
              bottom: AppDimensions.marginOrPadding24,
              indent: AppDimensions.marginOrPadding24,
              endIndent: AppDimensions.marginOrPadding24,
            ),

          // Stats
          if (status != AdStatusEnum.draft) const ManageAdStatsWidget(),
        ],
      ),
    );
  }
}