import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/ad_widget_index_provider.dart';
import 'widgets/ad_widget.dart';

class AdsContent extends ConsumerWidget {
  const AdsContent({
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
        (value) => value.viewModels,
      ),
    );

    final title = ref.watch(
      adsControllerProvider.select(
        (value) => value.title,
      ),
    );

    // if (isLoadingAdViewModels) {
    //   return const Center(
    //     child: AppProgressWidget(),
    //   );
    // }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppSkeletonizerWidget(
          isLoading: isLoadingAdViewModels,
          child: AppTextWidget(
            title,
            fontSize: AppDimensions.fontSize24,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ads list
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              viewModels.length,
              (
                int index,
              ) =>
                  ProviderScope(
                overrides: [
                  adWidgetIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: const AdWidget().addMargin(
                  start: index == 0 ? AppDimensions.zero : AppDimensions.marginOrPadding10,
                ),
              ),
            ),
          ),
        ),

        // SizedBox(
        //   height: 500,
        //   child: ListView.builder(
        //     itemCount: 10,
        //     itemExtent: 200,
        //     cacheExtent: 200,
        //     scrollDirection: Axis.horizontal,
        //     itemBuilder: (
        //       BuildContext context,
        //       int index,
        //     ) {
        //       return ProviderScope(
        //         overrides: [
        //           adWidgetIndexProvider.overrideWithValue(
        //             index,
        //           ),
        //         ],
        //         child: const AdWidget(),
        //       );
        //     },
        //   ),
        // ),
      ],
    );
  }
}