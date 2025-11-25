import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UserInfoDetailsRatingsRatingsView extends ConsumerWidget {
  const UserInfoDetailsRatingsRatingsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedRatingFilterKey = 'all';

    return Column(
      children: [
        // Ratings filters
        Row(
          children: [
            // All
            AppButtonWidget(
              text: '${context.localization.all} (99)',
              fontSize: AppDimensions.fontSize14,
              isGradient: false,
              height: AppDimensions.height40,
              radius: AppDimensions.radius06,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding06,
              ),
              isBordered: selectedRatingFilterKey != 'all',
              borderColor: context.theme.colorScheme.onSurface,
              textColor: selectedRatingFilterKey == 'all'
                  ? context.theme.colorScheme.onPrimary
                  : context.theme.colorScheme.onSurface,
              color: selectedRatingFilterKey == 'all'
                  ? context.theme.primaryColor
                  : context.theme.colorScheme.surface,
              onPressed: () {},
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Members only
            AppButtonWidget(
              text: '${context.localization.membersOnly} (99)',
              fontSize: AppDimensions.fontSize14,
              isGradient: false,
              height: AppDimensions.height40,
              radius: AppDimensions.radius06,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding06,
              ),
              isBordered: selectedRatingFilterKey != 'membersOnly',
              borderColor: context.theme.colorScheme.onSurface,
              textColor: selectedRatingFilterKey == 'membersOnly'
                  ? context.theme.colorScheme.onPrimary
                  : context.theme.colorScheme.onSurface,
              color: selectedRatingFilterKey == 'membersOnly'
                  ? context.theme.primaryColor
                  : context.theme.colorScheme.surface,
              onPressed: () {},
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Rating with comment
            AppButtonWidget(
              text: '${context.localization.ratingWithComment} (99)',
              fontSize: AppDimensions.fontSize14,
              isGradient: false,
              height: AppDimensions.height40,
              radius: AppDimensions.radius06,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding06,
              ),
              isBordered: selectedRatingFilterKey != 'ratingWithComment',
              borderColor: context.theme.colorScheme.onSurface,
              textColor: selectedRatingFilterKey == 'ratingWithComment'
                  ? context.theme.colorScheme.onPrimary
                  : context.theme.colorScheme.onSurface,
              color: selectedRatingFilterKey == 'ratingWithComment'
                  ? context.theme.primaryColor
                  : context.theme.colorScheme.surface,
              onPressed: () {},
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Ratings list
        Column(
          children: [
            ...List.generate(
              10,
              (
                int index,
              ) {
                return Column(
                  children: [
                    // Divider
                    if (index != 0)
                      const AppDividerWidget(
                        color: AppColors.gray03,
                        height: AppDimensions.marginOrPadding40,
                      ),

                    // Rating
                    Column(
                      children: [
                        Row(
                          children: [
                            // Title
                            AppTextWidget(
                              context.localization.all,
                              fontWeight: FontWeight.w800,
                            ),

                            // Star icon
                            AppIconWidget(
                              iconData: Icons.star,
                              color: AppColors.yellow01,
                            ),

                            // Rating
                            AppTextWidget(
                              '5',
                            ),

                            // Spacer
                            const Spacer(),

                            // Time
                            AppTextWidget(
                              '12/12/2025',
                              fontSize: AppDimensions.fontSize14,
                              textColor: AppColors.gray02,
                            ),
                          ],
                        ),

                        // Space
                        const Gap(
                          AppDimensions.marginOrPadding10,
                        ),

                        // Comment
                        AppTextWidget(
                          'نص تجريبي بكل معنى الكلمة تجربة تجربة تجربة تجربة تجربة تجربة تجربة تجربة تجربة',
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}