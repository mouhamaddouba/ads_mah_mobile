import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:flutter/material.dart';

class AdsManageControlsInputWidget extends StatelessWidget {
  final IconData icon;
  final bool isEnabled;
  final void Function() onTap;

  const AdsManageControlsInputWidget({
    super.key,
    required this.icon,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppIconButtonWidget(
      iconData: icon,
      backgroundColor: isEnabled ? context.theme.colorScheme.primary : context.theme.disabledColor,
      color: context.theme.colorScheme.onPrimary,
      width: AppDimensions.width30,
      height: AppDimensions.width30,
      radius: AppDimensions.radius05,
      iconSize: AppDimensions.iconSize20,
      onTap: onTap,
    );
  }
}