import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/ads/core/values/enums/ads_filter_options_type_enum.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads_filter/providers/ads_filter_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AdsFilterCategorySpecOptionsHeaderWidget extends ConsumerWidget {
  final String title;

  const AdsFilterCategorySpecOptionsHeaderWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      children: [
        // Back
        AppIconButtonWidget(
          width: AppDimensions.width20,
          height: AppDimensions.height20,
          iconSize: AppDimensions.iconSize20,
          iconData: Icons.arrow_back_ios,
          isCircular: true,
          onTap: () {
            final controller = ref.read(
              adsFilterControllerProvider.notifier,
            );
            controller.updateCurrentFilterOptions(
              currentFilterOptions: AdsFilterOptionsTypeEnum.root,
            );
          },
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            title,
            fontWeight: FontWeight.w800,
            textAlign: TextAlign.center,
          ),
        ),

        // Space
        const SizedBox(
          width: AppDimensions.width20,
          height: AppDimensions.height20,
        ),
      ],
    );
  }
}