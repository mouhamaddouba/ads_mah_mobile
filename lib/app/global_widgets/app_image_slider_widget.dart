import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_constants.dart';

class AppImageSliderWidget extends HookWidget {
  final List<String> imagesUrls;
  final int activeImageIndex;
  final bool disableImagePreview;
  final PageController? pageController;
  final void Function(int)? onPageChanged;
  final bool withOverlay;
  final double overlayOpacity;
  final bool withDotsIndicator;
  final Color? activeIndicatorColor;
  final Color? inActiveIndicatorColor;
  final double? indicatorStart;
  final double? indicatorTop;
  final double? indicatorEnd;
  final double? indicatorBottom;

  const AppImageSliderWidget({
    super.key,
    required this.imagesUrls,
    required this.activeImageIndex,
    this.disableImagePreview = true,
    this.pageController,
    this.onPageChanged,
    this.withOverlay = false,
    this.overlayOpacity = AppConstants.opacity_03,
    this.withDotsIndicator = false,
    this.activeIndicatorColor,
    this.inActiveIndicatorColor,
    this.indicatorStart,
    this.indicatorTop,
    this.indicatorEnd,
    this.indicatorBottom,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final activeImageIndexState = useState<int>(
      activeImageIndex,
    );
    final imagesPageController = pageController ?? usePageController();
    final shouldShowIndicator = imagesUrls.length > 1;

    return Stack(
      children: [
        // ImageSlider
        PageView.builder(
          itemCount: imagesUrls.length,
          controller: imagesPageController,
          onPageChanged: (
            int page,
          ) {
            activeImageIndexState.value = page;

            onPageChanged?.call(
              page,
            );
          },
          itemBuilder: (
            BuildContext context,
            int index,
          ) {
            final imageUrl = imagesUrls[index];
            final imageUrlIsNullOrEmpty = imageUrl.isNullOrEmpty;

            return AppImageWidget(
              path: imageUrl,
              isRounded: true,
              radius: AppDimensions.zero,
              disablePreview: disableImagePreview,
              fit: imageUrlIsNullOrEmpty ? BoxFit.contain : BoxFit.cover,
              paddingValue: AppDimensions.zero,
              pathsToPreview: imagesUrls,
              selectedIndex: index,
            );
          },
        ),

        // Overlay
        if (withOverlay)
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppDimensions.marginOrPadding10,
                  vertical: AppDimensions.marginOrPadding10,
                ),
                decoration: BoxDecoration(
                  color: Colors.black38.applyOpacity(
                    value: overlayOpacity,
                  ),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(
                      AppDimensions.zero,
                    ),
                    topLeft: Radius.circular(
                      AppDimensions.zero,
                    ),
                  ),
                ),
              ),
            ),
          ),

        // Indicator
        if (withDotsIndicator && shouldShowIndicator)
          PositionedDirectional(
            start: indicatorStart,
            top: indicatorTop,
            end: indicatorEnd,
            bottom: indicatorBottom,
            child: Consumer(
              builder: (
                BuildContext context,
                WidgetRef ref,
                Widget? child,
              ) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List<Widget>.generate(
                    imagesUrls.length,
                    (
                      int index,
                    ) =>
                        Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.marginOrPadding04,
                      ),
                      child: Container(
                        height: AppDimensions.marginOrPadding10,
                        width: activeImageIndexState.value == index ? AppDimensions.marginOrPadding20 : AppDimensions.marginOrPadding10,
                        decoration: BoxDecoration(
                          color: activeImageIndexState.value == index
                              ? activeIndicatorColor ?? context.theme.colorScheme.primary
                              : inActiveIndicatorColor ?? context.theme.hoverColor,
                          borderRadius: BorderRadius.all(
                            Radius.circular(
                              AppDimensions.radius08,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
