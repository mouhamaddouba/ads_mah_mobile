import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../l10n/providers/is_rtl_provider.dart';
import '../../../../core/values/app_dimensions.dart';

class SecuritySectionCardWidget extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final Color? iconBackground;
  final String title;
  final String subTitle;
  final void Function()? onTap;

  const SecuritySectionCardWidget({
    super.key,
    required this.icon,
    this.iconColor,
    this.iconBackground,
    required this.title,
    required this.subTitle,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final hasIconBackground = iconBackground != null;

    return AppContainerWidget(
      onTap: onTap,
      // shadowTop: true,
      // shadowBottom: true,
      // shadowStart: true,
      // shadowEnd: true,
      width: double.infinity,
      // color: context.theme.cardColor,
      color: AppColors.fillingSecondary,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding24,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Icon
                    AppIconWidget(
                      iconData: icon,
                      size: AppDimensions.iconSize20,
                      color: iconColor ?? context.theme.colorScheme.onSurface,
                      withBackground: hasIconBackground,
                      backgroundRadius: AppDimensions.radius30,
                      backgroundSize: AppDimensions.radius30,
                      backgroundColor: iconBackground ?? AppColors.gray03,
                    ),

                    // Space
                    Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Title
                    AppTextWidget(
                      title,
                      // textColor: context.theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                      fontSize: AppDimensions.fontSize20,
                    ),
                  ],
                ),

                // Space
                Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Sub title
                AppTextWidget(
                  subTitle,
                  // textColor: context.theme.colorScheme.primary,
                  fontWeight: FontWeight.w400,
                  fontSize: AppDimensions.fontSize16,
                ),
              ],
            ),
          ),

          // Arrow icon
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final isRtl = ref.watch(
                isRtlProvider,
              );

              return AppIconWidget(
                iconData: isRtl ? Icons.arrow_forward_ios : Icons.arrow_back_ios,
                size: AppDimensions.iconSize20,
              );
            },
          ),
        ],
      ),
    );
  }
}