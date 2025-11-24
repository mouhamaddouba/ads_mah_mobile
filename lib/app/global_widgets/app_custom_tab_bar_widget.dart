import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:flutter/material.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_icon_widget.dart';
import 'app_text_widget.dart';

class AppCustomTabBarWidget extends StatelessWidget {
  final List<AppCustomTabBarTab> tabs;
  final void Function({
    required int pressedTabIndex,
  }) onTabPressed;
  final int selectedTabIndex;
  final bool isScrollable;
  final double tabBarHeight;
  final bool isShadowEnabled;
  final Color? tabBarBackgroundColor;
  final Color tabBackgroundColor;
  final Color? tabIconColor;
  final Color? tabIconColorSelected;
  final Color? tabTextColor;
  final Color? tabTextColorSelected;
  final bool isTabSelectionIndicatorEnabled;
  final bool isTabSelectionIndicatorAtTop;
  final Color tabSelectionIndicatorColor;
  final Color tabPressSplashColor;
  final double tabIconSize;
  final double? tabIconSizeSelected;
  final double tabTextSize;
  final double? tabTextSizeSelected;
  final double tabSelectionIndicatorWidth;

  /// Only used if scrollable = true
  final double? tabWidth;

  const AppCustomTabBarWidget({
    super.key,
    required this.tabs,
    required this.onTabPressed,
    required this.selectedTabIndex,
    this.isScrollable = false,
    this.tabBarHeight = AppDimensions.height50,
    this.isShadowEnabled = false,
    this.tabBarBackgroundColor,
    this.tabBackgroundColor = AppColors.transparent,
    this.tabIconColor,
    this.tabIconColorSelected,
    this.tabTextColor,
    this.tabTextColorSelected,
    this.isTabSelectionIndicatorEnabled = true,
    this.isTabSelectionIndicatorAtTop = true,
    this.tabSelectionIndicatorColor = AppColors.white01,
    this.tabPressSplashColor = AppColors.white01,
    this.tabIconSize = AppDimensions.iconSize22,
    this.tabIconSizeSelected,
    this.tabTextSize = AppDimensions.fontSize10,
    this.tabTextSizeSelected,
    this.tabSelectionIndicatorWidth = AppDimensions.thickness03,
    this.tabWidth,
  })  : assert(
          tabs.length >= 2,
          'Tabs must be greater than 2',
        ),
        assert(
          selectedTabIndex >= 0 && selectedTabIndex < tabs.length,
          'Selected index must be between 0 and ${tabs.length - 1}',
        );

  @override
  Widget build(
    context,
  ) {
    final deviceScreenWidth = MediaQuery.of(
      context,
    ).size.width;

    // Tab bar
    return Container(
      height: tabBarHeight,
      width: double.infinity,
      decoration: BoxDecoration(
        color: tabBarBackgroundColor ?? context.theme.primaryColor,
        boxShadow: isShadowEnabled
            ? [
                const BoxShadow(
                  color: AppColors.black01,
                  blurRadius: AppDimensions.radius04,
                  offset: Offset(
                    AppDimensions.zero,
                    AppDimensions.offset02,
                  ),
                ),
              ]
            : null,

        // borderRadius: BorderRadiusDirectional.only(
        //   topStart: Radius.circular(
        //     50,
        //   ),
        //   topEnd: Radius.circular(
        //     50,
        //   ),
        //   bottomStart: Radius.circular(
        //     50,
        //   ),
        //   bottomEnd: Radius.circular(
        //     50,
        //   ),
        // ),
      ),
      // margin: EdgeInsetsDirectional.only(
      //   start: 10,
      //   end: 10
      // ),

      // Tabs
      child: isScrollable
          ? ListView.builder(
              padding: EdgeInsetsDirectional.zero,
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemExtent: tabWidth,
              cacheExtent: deviceScreenWidth * 2,
              itemBuilder: (
                context,
                index,
              ) =>
                  _AppCustomTabBarTabWidget(
                tabBar: this,
                index: index,
              ),
            )
          : Row(
              children: tabs
                  // .asMap() gives us the benefits from the index of each tab, that's why we
                  // didn't use only .map directly on tabs
                  .asMap()
                  .map(
                    (
                      index,
                      tab,
                    ) {
                      return MapEntry(
                        index,
                        Expanded(
                          child: _AppCustomTabBarTabWidget(
                            tabBar: this,
                            index: index,
                          ),
                        ),
                      );
                    },
                  )
                  .values
                  .toList(
                    growable: false,
                  ),
            ),
    );
  }
}

class _AppCustomTabBarTabWidget extends StatelessWidget {
  final AppCustomTabBarWidget tabBar;
  final int index;

  const _AppCustomTabBarTabWidget({
    super.key,
    required this.tabBar,
    required this.index,
  });

  @override
  Widget build(
    context,
  ) {
    final isSelectedTab = index == tabBar.selectedTabIndex;

    // Show or hide border on selection
    final selectionBorderStyle = isSelectedTab ? BorderStyle.solid : BorderStyle.none;

    final hasIcon = tabBar.tabs[index].iconData != null;
    final hasCustomWidget = tabBar.tabs[index].customWidget != null;
    final hasText = tabBar.tabs[index].text != null;

    final preparedIcon = hasIcon
        ? AppIconWidget(
            iconData: tabBar.tabs[index].iconDataSelected != null
                ? isSelectedTab
                    ? tabBar.tabs[index].iconDataSelected!
                    : tabBar.tabs[index].iconData!
                : tabBar.tabs[index].iconData!,
            color:
                isSelectedTab ? tabBar.tabIconColorSelected ?? tabBar.tabIconColor : tabBar.tabIconColor,
            size: isSelectedTab ? tabBar.tabIconSizeSelected ?? tabBar.tabIconSize : tabBar.tabIconSize,
          )
        : null;

    final preparedText = hasText
        ? AppTextWidget(
            tabBar.tabs[index].text!,
            fontSize:
                isSelectedTab ? tabBar.tabTextSizeSelected ?? tabBar.tabTextSize : tabBar.tabTextSize,
            textColor:
                isSelectedTab ? tabBar.tabTextColorSelected ?? tabBar.tabTextColor : tabBar.tabTextColor,
            fontWeight: isSelectedTab ? FontWeight.bold : FontWeight.normal,
          )
        : null;

    final tabComponents = [
      if (hasIcon) preparedIcon!,
      if (hasCustomWidget) tabBar.tabs[index].customWidget!,
      if (hasText) preparedText!,
    ];

    return Container(
      // Selection indicator
      decoration: BoxDecoration(
        border: tabBar.isTabSelectionIndicatorEnabled
            ? BorderDirectional(
                top: BorderSide(
                  style: tabBar.isTabSelectionIndicatorAtTop ? selectionBorderStyle : BorderStyle.none,
                  color: tabBar.tabSelectionIndicatorColor,
                  width: tabBar.tabSelectionIndicatorWidth,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
                bottom: BorderSide(
                  style: !tabBar.isTabSelectionIndicatorAtTop ? selectionBorderStyle : BorderStyle.none,
                  color: tabBar.tabSelectionIndicatorColor,
                  width: tabBar.tabSelectionIndicatorWidth,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              )
            : null,
      ),
      child: AppContainerWidget(
        onTap: () => tabBar.onTabPressed(
          pressedTabIndex: index,
        ),
        color: tabBar.tabBackgroundColor,
        shadowColor: AppColors.transparent,
        // pressSplashColor: tabBar.tabPressSplashColor,
        padding: EdgeInsetsDirectional.zero,
        child: SizedBox(
          width: tabBar.tabWidth,
          height: tabBar.tabBarHeight,
          child: tabComponents.length > 1
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: tabComponents,
                )
              : tabComponents.first,
        ),
      ),
    );
  }
}

class AppCustomTabBarTab {
  // Allowed: icon, customWidget, text, icon + text, customWidget + text
  final IconData? iconData;
  final IconData? iconDataSelected;
  final Widget? customWidget;
  final String? text;

  const AppCustomTabBarTab({
    this.iconData,
    this.iconDataSelected,
    this.customWidget,
    this.text,
  })  : assert(
          !(iconData == null && customWidget == null && text == null),
          'Tab cant be empty',
        ),
        assert(
          !(iconData != null && customWidget != null),
          'Tab cant have both an icon and a custom widget',
        ),
        assert(
          !(iconData == null && iconDataSelected != null),
          'Tab cant have an icon selected while not having a non-selected icon',
        );
}