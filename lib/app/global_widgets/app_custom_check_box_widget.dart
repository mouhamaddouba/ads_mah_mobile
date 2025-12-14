import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';

class AppCustomCheckBoxWidget extends StatelessWidget {
  final bool value;
  final void Function() onPressed;
  final bool enabled;
  final double width;
  final double height;
  final double borderRadius;
  final double iconSize;

  const AppCustomCheckBoxWidget({
    super.key,
    required this.value,
    required this.onPressed,
    this.enabled = true,
    this.width = AppDimensions.width20,
    this.height = AppDimensions.width20,
    this.borderRadius = AppDimensions.radius05,
    this.iconSize = AppDimensions.iconSize14,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadiusDirectional.all(
          Radius.circular(
            borderRadius,
          ),
        ),
        border: Border.all(
          color: _getBorderColor(
            context: context,
            isChecked: value,
          ),
          width: AppDimensions.width02,
        ),
        color: _getBackgroundColor(
          context: context,
          isChecked: value,
        ),
      ),
      child: AppRippleWidget(
        onTap: () {
          onPressed();
        },
        child: value
            ? Center(
                child: AppIconWidget(
                  iconData: Icons.check,
                  size: iconSize,
                  color: context.theme.colorScheme.secondary,
                ),
              )
            : const SizedBox.shrink(), // Hides the icon if not checked
      ),
    );
  }

  Color? _getBackgroundColor({
    required BuildContext context,
    required bool isChecked,
  }) {
    if (enabled && isChecked) {
      return context.theme.colorScheme.primary;
    }

    if (!enabled && isChecked) {
      return AppColors.gray01;
    }

    return null;
  }

  Color _getBorderColor({
    required BuildContext context,
    required bool isChecked,
  }) {
    if (enabled && isChecked) {
      return context.theme.colorScheme.primary;
    }

    return AppColors.gray01;
  }
}