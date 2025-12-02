import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/themes/providers/app_themes_provider.dart';
import '../core/themes/providers/is_dark_mode_provider.dart';
import '../core/utils/app_ui_utils.dart';
import '../global_widgets/app_image_widget.dart';

class AppBasePage extends ConsumerWidget {
  final Widget? appBar;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget content;
  final bool withAppBarHorizontalPadding;
  final bool withAppBarVerticalPadding;
  final bool withHorizontalPadding;
  final Color? backgroundColor;
  final String? backgroundImagePath;
  final Widget? backgroundWidget;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final bool withGestureDetector;
  final bool unFocusOnTap;
  final bool unFocusOnVerticalDragDown;

  final bool withForcedSafeArea;
  final bool overlapSystemBars;
  final bool bottomSafeArea;
  final Color? statusBarColor;
  final Color? systemNavigationBarColor;

  const AppBasePage({
    super.key,
    this.appBar,
    this.drawer,
    this.endDrawer,
    required this.content,
    this.withAppBarHorizontalPadding = true,
    this.withAppBarVerticalPadding = true,
    this.withHorizontalPadding = true,
    this.backgroundColor,
    this.backgroundImagePath,
    this.backgroundWidget,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.withGestureDetector = true,
    this.unFocusOnTap = true,
    this.unFocusOnVerticalDragDown = true,
    this.withForcedSafeArea = false,
    this.overlapSystemBars = false,
    this.bottomSafeArea = true,
    this.statusBarColor,
    this.systemNavigationBarColor,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    if (!withGestureDetector) {
      return _getPageWidget(
        context: context,
        ref: ref,
      );
    }

    return GestureDetector(
      onTap: () {
        if (!unFocusOnTap) {
          return;
        }

        AppUiUtils.unFocusAll(
          context,
        );
      },
      onVerticalDragDown: (
        DragDownDetails details,
      ) {
        if (!unFocusOnVerticalDragDown) {
          return;
        }

        AppUiUtils.unFocusAll(
          context,
        );
      },
      child: _getPageWidget(
        context: context,
        ref: ref,
      ),
    );
  }

  Widget _getPageWidget({
    required BuildContext context,
    required WidgetRef ref,
  }) {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    final appThemes = ref.read(
      appThemesProvider,
    );

    final systemUiOverlayStyle = appThemes.systemUiOverlayStyle(
      isDarkMode: isDarkMode,
      context: context,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemUiOverlayStyle.copyWith(
        statusBarColor: statusBarColor ??
            (overlapSystemBars ? Colors.transparent : context.theme.scaffoldBackgroundColor),
        systemNavigationBarColor: systemNavigationBarColor ?? AppColors.black87,
        systemNavigationBarDividerColor: systemNavigationBarColor ?? AppColors.black87,
      ),
      child: SafeArea(
        top: !overlapSystemBars,
        bottom: bottomSafeArea,
        child: Scaffold(
          key: key,
          backgroundColor: backgroundColor ?? context.theme.scaffoldBackgroundColor,
          extendBodyBehindAppBar: overlapSystemBars,
          extendBody: overlapSystemBars,
          appBar: appBar == null
              ? null
              : PreferredSize(
                  preferredSize: Size.fromHeight(
                    100.0,
                  ),
                  child: appBar!.addMargin(
                    start: withAppBarHorizontalPadding
                        ? AppDimensions.marginOrPadding16
                        : AppDimensions.zero,
                    top:
                        withAppBarVerticalPadding ? AppDimensions.marginOrPadding08 : AppDimensions.zero,
                    end: withAppBarHorizontalPadding
                        ? AppDimensions.marginOrPadding16
                        : AppDimensions.zero,
                    bottom:
                        withAppBarVerticalPadding ? AppDimensions.marginOrPadding16 : AppDimensions.zero,
                  ),
                ),
          body: Stack(
            children: [
              // Background image path
              if (backgroundImagePath != null)
                Positioned.fill(
                  child: AppImageWidget(
                    path: backgroundImagePath,
                    fit: BoxFit.cover,
                  ),
                ),

              // Background widget
              if (backgroundWidget != null)
                Positioned.fill(
                  child: backgroundWidget!,
                ),

              // Content
              Column(
                children: [
                  // Space
                  if (withForcedSafeArea)
                    Gap(
                      overlapSystemBars ? AppDimensions.marginOrPadding40 : AppDimensions.zero,
                    ),

                  // App bar
                  // if (appBar != null)
                  //   Padding(
                  //     padding: EdgeInsetsDirectional.symmetric(
                  //       horizontal: withAppBarHorizontalPadding ? AppDimensions.marginOrPadding16 : AppDimensions.zero,
                  //       vertical: withAppBarVerticalPadding ? AppDimensions.marginOrPadding16 : AppDimensions.zero,
                  //     ),
                  //     child: appBar!,
                  //   ),

                  // Content
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal:
                            withHorizontalPadding ? AppDimensions.marginOrPadding16 : AppDimensions.zero,
                      ),
                      child: content,
                    ),
                  ),
                ],
              ),
            ],
          ),
          drawer: drawer,
          endDrawer: endDrawer,
          bottomNavigationBar: bottomNavigationBar,
          floatingActionButton: floatingActionButton,
        ),
      ),
    );
  }
}