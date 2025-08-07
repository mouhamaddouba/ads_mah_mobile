import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_icon_widget.dart';
import 'app_ripple_widget.dart';
import 'app_text_widget.dart';

class AppTabBarWidget extends StatelessWidget {
  final Color? backgroundColor;
  final List<AppTabBarItem> items;
  final int selectedIndex;
  final String selectedKey;
  final void Function(
    String key,
    int index,
  ) onTap;
  final bool isBottomIndicator;

  const AppTabBarWidget({
    super.key,
    this.backgroundColor,
    required this.items,
    required this.selectedIndex,
    required this.selectedKey,
    required this.onTap,
    this.isBottomIndicator = false,
  }) : assert(
          items.length <= 5,
          'Items count must be <= 5',
        );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor ?? context.theme.bottomNavigationBarTheme.backgroundColor,
      height: AppDimensions.height60,
      child: Row(
        children: [
          for (var index = 0; index < items.length; ++index)
            Expanded(
              child: Container(
                height: double.infinity,
                width: index == selectedIndex ? context.width : double.infinity,
                margin: const EdgeInsets.all(
                  AppDimensions.marginOrPadding08,
                ),
                decoration: BoxDecoration(
                  color: index == selectedIndex ? context.theme.bottomNavigationBarTheme.selectedItemColor : null,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.radius08,
                  ),
                ),
                child: AppRippleWidget(
                  highlightColor: AppColors.transparent,
                  onTap: () {
                    onTap(
                      items[index].key,
                      index,
                    );
                  },
                  child: Ink(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icon
                        if (items[index].iconData != null || items[index].iconPath != null)
                          Flexible(
                            child: AppIconWidget(
                              iconData: items[index].iconData,
                              iconPath: items[index].iconPath,
                              color: index == selectedIndex
                                  ? context.theme.bottomNavigationBarTheme.selectedIconTheme!.color
                                  : context.theme.bottomNavigationBarTheme.unselectedIconTheme!.color,
                              size: index == selectedIndex
                                  ? context.theme.bottomNavigationBarTheme.selectedIconTheme!.size!
                                  : context.theme.bottomNavigationBarTheme.unselectedIconTheme!.size!,
                            ),
                          ),

                        // Space
                        if (items[index].text != null && index == selectedIndex)
                          const SizedBox(
                            width: AppDimensions.width04,
                          ),

                        // Text
                        if (items[index].text != null && index == selectedIndex)
                          Expanded(
                            child: AppTextWidget(
                              items[index].text ?? '',
                              maxLines: 1,
                              textColor: index == selectedIndex ? AppColors.white01 : AppColors.gray02,
                              fontSize: AppDimensions.fontSize14,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class AppTabBarItem {
  final String key;
  final String? text;
  final IconData? iconData;
  final String? iconPath;

  AppTabBarItem({
    required this.key,
    this.text,
    this.iconData,
    this.iconPath,
  }) : assert(
          iconData == null || iconPath == null,
          'iconData and iconPath cannot be not null at the same time',
        );
}
