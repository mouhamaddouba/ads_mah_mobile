import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';

class DashboardToggleDrawerView extends StatelessWidget {
  final bool isDrawerExpanded;
  final void Function() onArrowTap;

  const DashboardToggleDrawerView({
    super.key,
    required this.isDrawerExpanded,
    required this.onArrowTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppRippleWidget(
      highlightColor: AppColors.transparent,
      onTap: onArrowTap,
      child: Container(
        height: AppDimensions.height100,
        decoration: BoxDecoration(
          color: context.theme.colorScheme.primary,
          borderRadius: const BorderRadiusDirectional.only(
            topEnd: Radius.circular(
              AppDimensions.radius50,
            ),
            bottomEnd: Radius.circular(
              AppDimensions.radius50,
            ),
          ),
        ),
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding04,
          // start:
        ),
        child: Center(
          child: AppIconWidget(
            iconData: isDrawerExpanded ? Icons.arrow_back_ios : Icons.arrow_forward_ios,
            color: context.theme.colorScheme.onPrimary,
            size: AppDimensions.iconSize18,
          ),
        ),
      ),
    );
  }
}
