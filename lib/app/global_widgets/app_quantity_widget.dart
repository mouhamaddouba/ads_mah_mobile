import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_default_dialog_widget.dart';

class AppQuantityWidget extends ConsumerWidget {
  final double quantity;
  final double availableQuantity;
  final double fontSize;
  final double buttonSize;
  final void Function(
    double quantity,
  )? onChange;
  final void Function()? onDelete;

  const AppQuantityWidget({
    super.key,
    required this.quantity,
    this.fontSize = AppDimensions.fontSize16,
    required this.availableQuantity,
    this.buttonSize = AppDimensions.iconSize30,
    this.onChange,
    this.onDelete,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // TODO: Support fractions
    final canIncrease = quantity + 1.0 <= availableQuantity;
    final canDecrease = quantity > 1.0;

    final canDelete = onDelete != null;
    final canDirectDelete = quantity != 1.0 && canDelete;

    final increaseIconColor = canIncrease ? context.theme.colorScheme.primary : context.theme.disabledColor;

    final decreaseIconData = canDecrease || !canDelete ? Icons.remove : Icons.delete_outline_rounded;
    final decreaseIconColor = canDecrease
        ? context.theme.colorScheme.primary
        : onDelete != null
            ? AppColors.red01
            : AppColors.disabled;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Increase
        AppIconWidget(
          iconData: Icons.add,
          size: AppDimensions.iconSize20,
          color: increaseIconColor,
          withBackground: true,
          backgroundRadius: AppDimensions.radius08,
          backgroundSize: buttonSize,
          backgroundColor: increaseIconColor,
          withBorder: true,
          borderColor: increaseIconColor,
          borderWidth: AppDimensions.thickness01,
          enableBackgroundColor: false,
          onTap: !canIncrease
              ? null
              : () {
                  onChange?.call(
                    1,
                  );
                },
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Quantity
        // TODO: Discuss if app quantity as 0.5, 0.25
        AppTextWidget(
          quantity.toString(),
          // quantity.round().toString().padLeft(
          //       2,
          //       '0',
          //     ),
          fontSize: fontSize,
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Decrease
        AppIconWidget(
          iconData: decreaseIconData,
          size: AppDimensions.iconSize20,
          color: decreaseIconColor,
          withBackground: true,
          backgroundRadius: AppDimensions.radius08,
          backgroundSize: buttonSize,
          backgroundColor: decreaseIconColor,
          withBorder: true,
          borderColor: decreaseIconColor,
          borderWidth: AppDimensions.thickness01,
          enableBackgroundColor: false,
          onTap: !canDecrease && !canDelete
              ? null
              : () async {
                  if (canDecrease) {
                    onChange?.call(
                      -1,
                    );

                    return;
                  }

                  await context.showAlertDialog(
                    message: context.localization.areYouSureToDelete,
                    dialogTypeEnum: DialogTypeEnum.danger,
                    onOk: () {
                      onChange?.call(
                        0,
                      );

                      onDelete?.call();

                      context.pop();
                    },
                    onCancel: () {
                      context.pop();
                    },
                  );
                },
        ),

        // Space
        if (canDirectDelete)
          Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Decrease
        if (canDirectDelete)
          AppIconWidget(
            iconData: Icons.delete_outline_rounded,
            size: AppDimensions.iconSize20,
            color: AppColors.red01,
            withBackground: true,
            backgroundRadius: AppDimensions.radius08,
            backgroundSize: buttonSize,
            backgroundColor: AppColors.red01,
            withBorder: true,
            borderColor: AppColors.red01,
            borderWidth: AppDimensions.thickness01,
            enableBackgroundColor: false,
            onTap: !canDirectDelete
                ? null
                : () async {
                    await context.showAlertDialog(
                      message: context.localization.areYouSureToDelete,
                      dialogTypeEnum: DialogTypeEnum.danger,
                      onOk: () {
                        onChange?.call(
                          0,
                        );

                        onDelete?.call();

                        context.pop();
                      },
                      onCancel: () {
                        context.pop();
                      },
                    );
                  },
          ),
      ],
    );
  }
}
