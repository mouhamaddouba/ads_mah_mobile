import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/providers/app_days_translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppContactInfoWorkingHoursWidget extends ConsumerWidget {
  final ContactInfo? contactInfo;

  const AppContactInfoWorkingHoursWidget({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final workingHours = contactInfo?.workingHours ?? [];

    if (workingHours.isEmpty) {
      return SizedBox.shrink();
    }

    return Wrap(
      alignment: WrapAlignment.start,
      runAlignment: WrapAlignment.start,
      spacing: AppDimensions.marginOrPadding10,
      runSpacing: AppDimensions.marginOrPadding10,
      direction: Axis.horizontal,
      verticalDirection: VerticalDirection.down,
      children: [
        for (final workingHour in workingHours)
          AppContainerWidget(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppTextWidget(
                  ref.watch(
                    appDaysTranslationProvider(
                      workingHour.dayOfWeek,
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Open time
                    AppTextWidget(
                      workingHour.openTime.isEmpty ? AppConstants.dashToken : workingHour.openTime,
                      fontSize: context.theme.textTheme.titleMedium?.fontSize,
                    ),

                    // Space
                    Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Icon
                    AppIconWidget(
                      iconData: Icons.arrow_forward_rounded,
                      size: AppDimensions.iconSize16,
                    ),

                    // Space
                    Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Close time
                    AppTextWidget(
                      workingHour.closeTime.isEmpty ? AppConstants.dashToken : workingHour.closeTime,
                      fontSize: context.theme.textTheme.titleMedium?.fontSize,
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
