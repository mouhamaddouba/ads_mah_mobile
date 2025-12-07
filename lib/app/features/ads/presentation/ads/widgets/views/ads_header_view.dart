import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_controller_provider.dart';

class AdsHeaderView extends ConsumerWidget {
  const AdsHeaderView({
    super.key,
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

    final viewModels = ref.watch(
      adsControllerProvider.select(
        (value) => value.filteredViewModels,
      ),
    );

    final isWithGoToSearch = ref.watch(
      adsControllerProvider.select(
        (value) => value.isWithGoToSearch,
      ),
    );

    final title = ref.watch(
      adsControllerProvider.select(
        (value) => value.title,
      ),
    );

    return Row(
      children: [
        // Title
        if (title.isNotNullOrEmpty)
          Expanded(
            child: AppSkeletonizerWidget(
              isLoading: isLoadingAdViewModels,
              child: AppTextWidget(
                title,
                fontSize: AppDimensions.fontSize24,
              ),
            ),
          ),

        // Spacer
        if (!title.isNotNullOrEmpty && isWithGoToSearch) const Spacer(),

        // Go to search button
        if (isWithGoToSearch)
          AppIconButtonWidget(
            iconData: Icons.arrow_forward,
            iconSize: AppDimensions.iconSize30,
            width: AppDimensions.width30,
            height: AppDimensions.height30,
            color: context.theme.colorScheme.onSurface,
            isCircular: true,
            onTap: () {
              if (isLoadingAdViewModels) {
                return;
              }

              final controller = ref.read(
                adsControllerProvider.notifier,
              );
              controller.adsToAdsSearch(
                categoryId: viewModels.firstOrNull?.data.category?.id ?? -1,
              );
            },
          ).addMargin(
            start: AppDimensions.marginOrPadding24,
          ),
      ],
    );
  }
}