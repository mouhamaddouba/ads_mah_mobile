import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/enums/ads_filter_options_type_enum.dart';
import '../../ads_filter/providers/ads_filter_controller_provider.dart';
import '../../ads_search/providers/ads_search_controller_provider.dart';
import '../providers/ads_controller_provider.dart';

class AdsFilterActiveFilterChipWidget extends ConsumerWidget {
  final String activeFilter;

  const AdsFilterActiveFilterChipWidget({
    super.key,
    required this.activeFilter,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdViewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.isLoadingAdViewModels,
      ),
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdViewModels,
      isIgnore: true,
      child: IntrinsicWidth(
        child: AppTextWidget(
          activeFilter,
          withBorder: true,
          borderColor: context.theme.colorScheme.onSurface,
          // height: AppDimensions.height40,
          // radius: AppDimensions.radius06,
          isChip: true,
          withBackground: true,
          backgroundColor: AppColors.blue03,
          backgroundRadius: AppDimensions.radius06,
          suffix: AppIconWidget(
            iconData: Icons.arrow_forward_ios,
            size: AppDimensions.iconSize20,
          ),
          onWidgetTap: () {
            final isLoadingCategories = ref.read(
              adsSearchControllerProvider.select(
                (value) => value.adsFilterData.isLoadingCategories,
              ),
            );

            if (!isLoadingCategories) {
              final adsFilterController = ref.read(
                adsFilterControllerProvider.notifier,
              );
              adsFilterController.updateCurrentFilterOptions(
                currentFilterOptions: AdsFilterOptionsTypeEnum.root,
              );

              context.openEndDrawer();
            }
          },
        ),
      ),
    );
  }
}