import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class AppCheckBoxWidget extends HookWidget {
  final bool value;
  final void Function(
    bool value,
  ) onChanged;
  final bool enabled;

  const AppCheckBoxWidget({
    super.key,
    required this.value,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    var isCheckedState = useState(
      value,
    );

    useEffect(
      () {
        if (value != isCheckedState.value) {
          isCheckedState.value = value;
        }

        return null;
      },
      [
        value,
      ],
    );

    return Container(
      width: AppDimensions.width20,
      height: AppDimensions.height20,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: const BorderRadiusDirectional.all(
          Radius.circular(
            AppDimensions.radius05,
          ),
        ),
        border: Border.all(
          color: _getBorderColor(
            context: context,
            isChecked: isCheckedState.value,
          ),
          width: AppDimensions.width02,
        ),
        color: _getBackgroundColor(
          context: context,
          isChecked: isCheckedState.value,
        ),
      ),
      child: AppRippleWidget(
        onTap: () {
          isCheckedState.value = !isCheckedState.value;
          onChanged(
            isCheckedState.value,
          );
        },
        child: isCheckedState.value
            ? Center(
                child: AppIconWidget(
                  iconData: Icons.check,
                  size: AppDimensions.iconSize14,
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
