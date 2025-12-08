import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppTabBarWidget extends StatelessWidget {
  final Color? backgroundColor;
  final Map<String, AppTabBarItem> items;
  final String selectedKey;
  final void Function(
    String key,
  ) onTap;
  final bool isBottomIndicator;
  final double bottomIndicatorThickness;
  final Color? selectedItemColor;
  final Color? selectedItemBackgroundColor;
  final Color? unselectedItemColor;
  final Color? unselectedItemBackgroundColor;
  final double? selectedItemSize;
  final double? unselectedItemSize;

  const AppTabBarWidget({
    super.key,
    this.backgroundColor,
    required this.items,
    required this.selectedKey,
    required this.onTap,
    this.isBottomIndicator = false,
    this.bottomIndicatorThickness = AppDimensions.borderWidth,
    this.selectedItemColor,
    this.selectedItemBackgroundColor,
    this.unselectedItemColor,
    this.unselectedItemBackgroundColor,
    this.selectedItemSize,
    this.unselectedItemSize,
  }) : assert(
          items.length <= 5,
          'Items count must be <= 5',
        );

  @override
  Widget build(
    BuildContext context,
  ) {
    return Container(
      color: backgroundColor ?? context.theme.bottomNavigationBarTheme.backgroundColor,
      height: AppDimensions.height60,
      child: Row(
        children: [
          ...items.map(
            (
              String key,
              AppTabBarItem item,
            ) {
              return MapEntry(
                key, // Important
                Expanded(
                  child: Container(
                    height: double.infinity,
                    width: key == selectedKey ? context.width : double.infinity,
                    margin: const EdgeInsets.all(
                      AppDimensions.marginOrPadding08,
                    ),
                    decoration: isBottomIndicator
                        ? BoxDecoration(
                            border: Border(
                            bottom: BorderSide(
                              style: key == selectedKey ? BorderStyle.solid : BorderStyle.none,
                              width: bottomIndicatorThickness,
                              color: context.theme.bottomNavigationBarTheme.selectedItemColor ??
                                  context.theme.primaryColor,
                            ),
                          ))
                        : BoxDecoration(
                            color: key == selectedKey
                                ? selectedItemBackgroundColor ??
                                    context.theme.bottomNavigationBarTheme.selectedItemColor
                                : unselectedItemBackgroundColor,
                            borderRadius: BorderRadius.circular(
                              AppDimensions.radius08,
                            ),
                          ),
                    child: AppRippleWidget(
                      highlightColor: AppColors.transparent,
                      onTap: () {
                        onTap(
                          key,
                        );
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon
                          if (item.icon != null)
                            Flexible(
                              child: Icon(
                                item.icon,
                                color: key == selectedKey
                                    ? selectedItemColor ??
                                        context.theme.bottomNavigationBarTheme.selectedIconTheme!.color
                                    : unselectedItemColor ??
                                        context
                                            .theme.bottomNavigationBarTheme.unselectedIconTheme!.color,
                                size: key == selectedKey
                                    ? selectedItemSize ??
                                        context.theme.bottomNavigationBarTheme.selectedIconTheme!.size
                                    : unselectedItemSize ??
                                        context.theme.bottomNavigationBarTheme.unselectedIconTheme!.size,
                              ),
                            ),

                          // Space
                          const SizedBox(
                            width: AppDimensions.width04,
                          ),

                          // // Text
                          if (item.text != null)
                            Flexible(
                              child: AppTextWidget(
                                item.text ?? '',
                                maxLines: 1,
                                textColor: key == selectedKey
                                    ? selectedItemColor ??
                                        context.theme.bottomNavigationBarTheme.selectedIconTheme!.color
                                    : unselectedItemColor ??
                                        context
                                            .theme.bottomNavigationBarTheme.unselectedIconTheme!.color,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ).values,
        ],
      ),
    );
  }
}

class AppTabBarItem {
  final String? text;
  final IconData? icon;

  const AppTabBarItem({
    this.text,
    this.icon,
  });
}