import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';

import 'app_icon_widget.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppListTileWidget extends HookWidget {
  final bool isExpandedInitialValue;
  final void Function()? onTap;
  final String? title;
  final Color? titleColor;
  final Widget? titleWidget;
  final String subtitle;
  final Color? subtitleColor;

  final Widget? content;
  final Color? background;
  final double? elevation;
  final double radius;
  final Widget? prefix;
  final Widget? suffix;
  final bool isSingleRow;
  final EdgeInsetsGeometry? margin;

  final Color? highlightColor;

  const AppListTileWidget({
    super.key,
    this.onTap,
    this.title,
    this.titleColor,
    this.titleWidget,
    this.prefix,
    this.subtitle = '',
    this.subtitleColor,
    this.content,
    this.background,
    this.elevation,
    this.radius = AppDimensions.radius08,
    this.suffix,
    this.isSingleRow = true,
    this.isExpandedInitialValue = false,
    this.margin = const EdgeInsetsDirectional.symmetric(
      vertical: AppDimensions.marginOrPadding10,
      horizontal: AppDimensions.marginOrPadding10,
    ),
    this.highlightColor,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    var isExpanded = useState(
      isExpandedInitialValue,
    );

    return Material(
      elevation: elevation ?? AppDimensions.appElevation,
      borderRadius: BorderRadius.all(
        Radius.circular(
          radius,
        ),
      ),
      color: background ?? context.theme.colorScheme.surface,
      child: Column(
        children: [
          // Title and icon
          AppRippleWidget(
            highlightColor: highlightColor,
            onTap: _onTap(
              isExpanded: isExpanded,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(
                radius,
              ),
            ),
            child: Container(
              margin: margin,
              child: Row(
                children: [
                  // Icon
                  if (prefix != null) prefix!,

                  // Space
                  if (prefix != null)
                    const SizedBox(
                      width: AppDimensions.marginOrPadding10,
                    ),

                  // Title and subtitle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        if (title != null)
                          AppTextWidget(
                            title ?? '',
                            textColor: titleColor ?? context.theme.textTheme.titleMedium!.color,
                            fontSize: AppDimensions.fontSize16,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.start,
                            maxLines: 1,
                          ),

                        // ValueWidget
                        if (titleWidget != null) titleWidget!,

                        // Space
                        if (subtitle.isNotEmpty)
                          const SizedBox(
                            height: AppDimensions.height03,
                          ),

                        // Subtitle
                        if (subtitle.isNotEmpty)
                          AppTextWidget(
                            subtitle,
                            textColor: subtitleColor ?? context.theme.textTheme.titleMedium!.color,
                            fontSize: AppDimensions.fontSize14,
                            fontWeight: FontWeight.w400,
                            textAlign: TextAlign.start,
                            maxLines: 1,
                          ),
                      ],
                    ),
                  ),

                  // Space
                  if (suffix != null)
                    const Gap(
                      AppDimensions.marginOrPadding16,
                    ),

                  // Icon
                  if (isSingleRow && suffix != null) suffix!,

                  // Icon
                  if (!isSingleRow)
                    Row(
                      children: [
                        // Suffix
                        if (suffix != null) suffix!,

                        // Space
                        const Gap(
                          AppDimensions.marginOrPadding10,
                        ),

                        // Icon
                        AppIconWidget(
                          iconData: isExpanded.value ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                          color: context.theme.colorScheme.primary,
                          size: AppDimensions.iconSize20,
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),

          // Content with space bottom
          if (content != null && isExpanded.value)
            Column(
              children: [
                // Content
                content!,

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                )
              ],
            ),
        ],
      ),
    );
  }

  void Function()? _onTap({
    required ValueNotifier<bool> isExpanded,
  }) {
    if (onTap != null) {
      return () {
        isExpanded.value = !isExpanded.value;

        if (onTap != null) {
          onTap!();
        }
      };
    }

    if (!isSingleRow && content != null) {
      return () {
        isExpanded.value = !isExpanded.value;
      };
    }

    return null;
  }
}
