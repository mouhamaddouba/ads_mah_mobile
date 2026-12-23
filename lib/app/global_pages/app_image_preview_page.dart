import 'dart:io';
import 'dart:ui';

import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';

import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_generative_cover_widget.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:photo_view/photo_view.dart';

import '../core/env/env_configs.dart';
import '../core/values/constants/app_constants.dart';
import '../global_widgets/app_back_widget.dart';

class AppImagePreviewPage extends HookWidget {
  final String path;
  final dynamic tag;
  final Color? backgroundColor;
  final List<String> pathsToPreview;
  final int selectedIndex;
  final Map<String, String>? headers;

  const AppImagePreviewPage({
    super.key,
    required this.path,
    this.tag,
    this.backgroundColor,
    this.pathsToPreview = const [],
    this.selectedIndex = 0,
    this.headers,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final imagesPageController = usePageController(
      initialPage: selectedIndex,
    );

    final effectivePathsToPreview = useMemoized(
      () {
        final list = pathsToPreview.isEmpty
            ? [
                path,
              ]
            : pathsToPreview;
        return list
            .map(
              (e) => e,
            )
            .toList();
      },
      [
        pathsToPreview,
        path,
      ],
    );

    final pathState = useState<String>(
      path,
    );

    final selectedIndexState = useState<int>(
      selectedIndex,
    );

    useEffect(
      () {
        if (selectedIndexState.value >= 0 && selectedIndexState.value < effectivePathsToPreview.length) {
          pathState.value = effectivePathsToPreview[selectedIndexState.value];
          if (imagesPageController.hasClients && imagesPageController.page?.round() != selectedIndexState.value) {
            imagesPageController.jumpToPage(
              selectedIndexState.value,
            );
          }
        }

        return null;
      },
      [
        selectedIndexState.value,
      ],
    );

    return AppBasePage(
      withGestureDetector: false,
      content: Stack(
        children: [
          // Image as background
          Positioned.fill(
            child: AppImageWidget(
              path: pathState.value,
              fit: BoxFit.cover,
              headers: headers,
            ),
          ),

          // Blur
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: 15.0,
                sigmaY: 15.0,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.black01.applyOpacity(
                    value: AppConstants.opacity_03,
                  ),
                ),
              ),
            ),
          ),

          PageView.builder(
            itemCount: effectivePathsToPreview.length,
            controller: imagesPageController,
            onPageChanged: (
              int page,
            ) {
              selectedIndexState.value = page;

              // onPageChanged?.call(
              //   page,
              // );
            },
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              final currentPath = effectivePathsToPreview[index];

              if (currentPath.startsWith('cover:')) {
                return PhotoView.customChild(
                  backgroundDecoration: BoxDecoration(
                    color: AppColors.transparent,
                  ),
                  childSize: const Size(640, 480),
                  child: AppGenerativeCoverWidget.fromPath(
                    currentPath,
                    width: 640,
                    height: 480,
                  ),
                );
              }

              final ImageProvider image;
              if (currentPath.contains('http')) {
                image = CachedNetworkImageProvider(
                  currentPath,
                  headers: {
                    'Accept': 'image/*, application/json',
                    EnvConfigs.headerApplicationKey: EnvConfigs.headerApplicationValue,
                    ...?headers,
                  },
                );
              } else if (currentPath.startsWith("asset") == true) {
                image = AssetImage(
                  currentPath,
                );
              } else {
                image = FileImage(
                  File(
                    currentPath,
                  ),
                );
              }
              return PhotoView(
                backgroundDecoration: BoxDecoration(
                  color: AppColors.transparent,
                ),
                heroAttributes: PhotoViewHeroAttributes(
                  tag: tag ?? UniqueKey(),
                ),
                loadingBuilder: (context, event) => Center(
                  child: CircularProgressIndicator(
                    color: context.theme.colorScheme.onPrimary,
                    value: event == null ? 0.0 : event.cumulativeBytesLoaded.toDouble() / (event.expectedTotalBytes ?? 0),
                  ),
                ),
                imageProvider: image,
              );
            },
          ),

          //  Back
          PositionedDirectional(
            start: AppDimensions.marginOrPadding16,
            top: AppDimensions.marginOrPadding50,
            child: AppBackWidget(
              backgroundColor: context.theme.colorScheme.primary.applyOpacity(
                value: AppConstants.opacity_01,
              ),
              color: AppColors.gray04,
            ),
          ),

          // Gallery
          if (effectivePathsToPreview.length > 1)
            PositionedDirectional(
              start: AppDimensions.zero,
              end: AppDimensions.zero,
              bottom: AppDimensions.marginOrPadding30,
              child: SizedBox(
                height: AppDimensions.height60,
                child: ListView.separated(
                  padding: EdgeInsetsDirectional.only(
                    start: AppDimensions.marginOrPadding16,
                    end: AppDimensions.marginOrPadding16,
                  ),
                  scrollDirection: Axis.horizontal,
                  primary: true,
                  physics: ClampingScrollPhysics(),
                  itemCount: effectivePathsToPreview.length,
                  itemBuilder: (
                    BuildContext context,
                    int index,
                  ) {
                    final isSelected = selectedIndexState.value == index;

                    return AppImageWidget(
                      path: effectivePathsToPreview[index],
                      fit: BoxFit.cover,
                      width: isSelected ? AppDimensions.width60 : AppDimensions.width60,
                      height: isSelected ? AppDimensions.height60 : AppDimensions.width60,
                      radius: AppDimensions.radius08,
                      isRounded: true,
                      headers: headers,
                      border: !isSelected
                          ? null
                          : Border.all(
                              color: context.theme.colorScheme.primary,
                              width: AppDimensions.thickness02,
                            ),
                      onPressed: () {
                        selectedIndexState.value = index;
                      },
                    );
                  },
                  separatorBuilder: (
                    BuildContext context,
                    int index,
                  ) {
                    return const Gap(
                      AppDimensions.marginOrPadding10,
                    );
                  },
                ),
              ),
            ),
        ],
      ),
      withAppBarHorizontalPadding: false,
      withAppBarVerticalPadding: false,
      withHorizontalPadding: false,
      overlapSystemBars: true,
    );
  }
}
