import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_filter_options_type_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../ads_filter/providers/ads_filter_controller_provider.dart';
import '../../../ads_search/providers/ads_search_controller_provider.dart';
import '../../providers/ads_controller_provider.dart';
import 'ads_search_input_view.dart';

class AdsFilterAndTitleSearchView extends ConsumerWidget {
  const AdsFilterAndTitleSearchView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isWithAdTitleSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithAdTitleSearch,
      ),
    );

    final isWithFilter = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithFilter,
      ),
    );

    final isLoadingCategories = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData.isLoadingCategories,
      ),
    );

    final categories = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData.categories,
      ),
    );

    final isLoadingFilteredAds = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.isLoadingFilteredAds,
      ),
    );

    final isLoading = isLoadingCategories || isLoadingFilteredAds;

    return Row(
      children: [
        // Ad title Search input
        if (isWithAdTitleSearch)
          const Expanded(
            flex: 3,
            child: AdsSearchInputView(),
          ),

        // Space
        if (isWithFilter && isWithAdTitleSearch)
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Filter button
        if (isWithFilter)
          Expanded(
            flex: 1,
            child: isLoading
                ? AppContainerWidget(
                    height: AppDimensions.height48,
                    padding: EdgeInsetsDirectional.zero,
                    border: Border.all(
                      color: context.theme.colorScheme.onSurface,
                    ),
                    child: const AppProgressWidget(
                      size: AppDimensions.circleSize20,
                    ),
                  )
                : categories.isNullOrEmpty
                    ? const SizedBox.shrink()
                    : AppButtonWidget(
                        text: context.localization.filter,
                        isGradient: false,
                        color: context.theme.colorScheme.surface,
                        isBordered: true,
                        textColor: context.theme.colorScheme.onSurface,
                        borderColor: context.theme.colorScheme.onSurface,
                        fontWeight: FontWeight.w400,
                        icon: AppIconWidget(
                          iconData: Icons.tune_outlined,
                          size: AppDimensions.iconSize20,
                        ),
                        onPressed: () {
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
      ],
    );
  }
}