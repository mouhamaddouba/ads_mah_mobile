import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import '../core/values/app_strings.dart';
import 'app_button_widget.dart';
import 'app_icon_widget.dart';
import 'app_text_widget.dart';

class AppDefaultDialogWidget extends ConsumerWidget {
  final String? title;
  final String message;
  final Widget? icon;
  final DialogTypeEnum dialogTypeEnum;
  final String? textOk;
  final String? textCancel;
  final Widget? content;
  List<Widget> actionButtons;
  final Function()? onOk;
  final Function()? onCancel;
  final Function()? onClose;

  AppDefaultDialogWidget({
    super.key,
    this.title,
    this.message = AppStrings.alertMassageNoContentText,
    this.icon,
    this.dialogTypeEnum = DialogTypeEnum.primary,
    this.textOk,
    this.textCancel,
    this.content,
    this.actionButtons = const [],
    this.onOk,
    this.onCancel,
    this.onClose,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final textCancelTemp = textCancel ?? context.localization.cancel;
    final textConfirmTemp = textOk ?? context.localization.ok;

    final paddingCancelFactor = textCancelTemp.length < 5 ? 2 : 1;
    final paddingConfirmFactor = textConfirmTemp.length < 5 ? 2 : 1;

    if (actionButtons.isEmpty) {
      actionButtons = [
        // Cancel
        if (onCancel != null)
          AppButtonWidget(
            text: textCancelTemp,
            onPressed: onCancel,
            isGradient: false,
            textColor: context.theme.textTheme.titleMedium!.color!,
            color: context.theme.colorScheme.surface,
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding08 * paddingCancelFactor,
              end: AppDimensions.marginOrPadding08 * paddingCancelFactor,
            ),
          ),

        // Space
        if (onCancel != null && onOk != null)
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Ok
        if (onOk != null)
          AppButtonWidget(
            text: textConfirmTemp,
            onPressed: onOk ??
                () {
                  ref.router.pop();
                },
            isGradient: false,
            textColor: _getPrimaryColor(
              context: context,
            ),
            color: AppColors.transparent,
            //_getPrimaryColor().applyOpacity(),
            padding: EdgeInsetsDirectional.only(
              start: AppDimensions.marginOrPadding08 * paddingConfirmFactor,
              end: AppDimensions.marginOrPadding08 * paddingConfirmFactor,
            ),
          ),
      ];
    }

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppDimensions.radius08,
        ),
      ),
      elevation: AppDimensions.elevation04,
      child: ClipRRect(
        borderRadius: const BorderRadiusDirectional.all(
          Radius.circular(
            AppDimensions.radius08,
          ),
        ),
        child: Container(
          color: context.theme.colorScheme.surface,
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppDimensions.marginOrPadding16,
              vertical: AppDimensions.marginOrPadding16,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon & Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Icon
                    if (dialogTypeEnum != DialogTypeEnum.neutral)
                      (icon != null)
                          ? icon!
                          : AppIconWidget(
                              iconData: _getIconData(),
                              color: _getPrimaryColor(
                                context: context,
                              ),
                              withBackground: true,
                              size: AppDimensions.iconSize18,
                              backgroundSize: AppDimensions.iconSize30,
                              backgroundColor: _getPrimaryColor(
                                context: context,
                              )!
                                  .applyOpacity(),
                            ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Title
                    if (dialogTypeEnum != DialogTypeEnum.neutral)
                      if (title != null)
                        Expanded(
                          child: AppTextWidget(
                            title ?? AppStrings.noticeLabel,
                            textAlign: TextAlign.start,
                            fontSize: AppDimensions.fontSize16,
                            fontWeight: FontWeight.w600,
                            textColor: _getPrimaryColor(
                              context: context,
                            ),
                          ),
                        ),

                    // Space
                    if (onClose != null)
                      const Gap(
                        AppDimensions.marginOrPadding10,
                      ),

                    // Close icon
                    if (onClose != null)
                      AppIconWidget(
                        iconData: Icons.clear,
                        color: AppColors.red01,
                        size: AppDimensions.iconSize24,
                        onTap: () {
                          onClose!.call();
                          context.pop();
                        },
                      ),
                  ],
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Content
                Flexible(
                  child: SingleChildScrollView(
                    child: Container(
                      alignment: message.isArabic ? AlignmentDirectional.topStart : AlignmentDirectional.topEnd,
                      child: content != null
                          ? content!
                          : AppTextWidget(
                              message,
                              textDirection: message.textDirection,
                              textColor: context.theme.textTheme.bodyMedium!.color,
                              fontSize: AppDimensions.fontSize16,
                              fontWeight: FontWeight.w500,
                            ),
                    ),
                  ),
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding16,
                ),

                // Action Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actionButtons,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData? _getIconData() {
    if (dialogTypeEnum == DialogTypeEnum.error) {
      return Icons.error_outline_rounded;
    }

    if (dialogTypeEnum == DialogTypeEnum.warning) {
      return Icons.error_outline_rounded;
    }

    if (dialogTypeEnum == DialogTypeEnum.success) {
      return Icons.check;
    }

    if (dialogTypeEnum == DialogTypeEnum.question) {
      return Icons.question_mark;
    }

    if (dialogTypeEnum == DialogTypeEnum.danger) {
      return Icons.error_outline_rounded;
    }

    return Icons.check;
  }

  Color? _getPrimaryColor({
    required BuildContext context,
  }) {
    if (dialogTypeEnum == DialogTypeEnum.error) {
      return AppColors.errorLight;
    }

    if (dialogTypeEnum == DialogTypeEnum.warning) {
      return AppColors.warningLight;
    }

    if (dialogTypeEnum == DialogTypeEnum.success) {
      return AppColors.successLight;
    }

    if (dialogTypeEnum == DialogTypeEnum.question) {
      return AppColors.successLight;
    }

    if (dialogTypeEnum == DialogTypeEnum.danger) {
      return AppColors.errorLight;
    }

    return context.theme.colorScheme.primary;
  }
}

enum DialogTypeEnum {
  neutral,
  primary,
  success,
  warning,
  error,
  question,
  danger,
}
