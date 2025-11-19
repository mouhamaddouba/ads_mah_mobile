import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ad_details_controller_provider.dart';

class AdDetailsAdLocationView extends ConsumerWidget {
  const AdDetailsAdLocationView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModel = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final location = viewModel.data.location!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            // Icon
            AppIconWidget(
              iconData: Icons.location_on_outlined,
              size: AppDimensions.iconSize30,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Location
            AppTextWidget(
              location,
              fontSize: AppDimensions.fontSize24,
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Map? (Under development)
        AppContainerWidget(
          height: 200,
          width: double.infinity,
          color: AppColors.gray10,
          child: Center(
            child: AppTextWidget(
              context.localization.mapIsUnderDevelopment,
              fontSize: AppDimensions.fontSize24,
              fontWeight: FontWeight.w800,
              textColor: AppColors.white01,
            ),
          ),
        ),
      ],
    );
  }
}