import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ad_spec_widget_index_provider.dart';
import '../providers/ad_specs_controller_provider.dart';

class AdSpecWidget extends ConsumerWidget {
  const AdSpecWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.watch(
      appAssetsProvider,
    );

    final isLoadingAdSpecViewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.isLoadingAdSpecViewModels,
      ),
    );

    final index = ref.watch(
      adSpecWidgetIndexProvider,
    );

    final viewModels = ref.watch(
      adSpecsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final viewModel = viewModels[index];

    final categorySpecTitle = viewModel.data.categorySpec.title!;
    final value = viewModel.data.value;

    // TODO: isNullOrEmpty extension
    if (value == null || value.isEmpty) {
      return const SizedBox.shrink();
    }

    return AppSkeletonizerWidget(
      isLoading: false,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          AppIconWidget(
            iconData: Icons.list,
            size: AppDimensions.iconSize20,
            withBackground: true,
            backgroundSize: AppDimensions.iconSize30,
            backgroundColor: AppColors.fillingSecondary,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category spec title
                AppTextWidget(
                  categorySpecTitle,
                  textColor: AppColors.gray02,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Value
                AppTextWidget(
                  value,
                  fontWeight: FontWeight.w800,
                ),
              ],
            ),
          ),
        ],
      ).addMargin(
        top: index == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding10,
      ),
    );
  }
}