import 'dart:io';

import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'app_generative_cover_widget.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/env/env_configs.dart';
import '../core/values/app_dimensions.dart';
import '../routing/app_router_routes.dart';
import 'app_progress_widget.dart';

class AppImageWidget extends ConsumerWidget {
  final String? path;
  final List<String> pathsToPreview;
  final int selectedIndex;
  final String? pathWithoutCompressing;
  final dynamic tag;
  final String? secondPath;
  final Color? color;
  final Color? backgroundColor;
  final bool? keepOriginalColor;
  final bool deleteCashAfter1Day;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double scale;
  final bool fileWithPlaceholder;
  final bool isCircle;
  final bool isRounded;
  final double radius;
  final BorderRadiusGeometry? borderRadius;

  final bool isPadding;
  final double paddingValue;
  final bool isCenter;
  final Border? border;
  final EdgeInsetsDirectional? borderPadding;
  final bool disablePreview;
  final Function? onPressed;
  final Widget Function(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  )? errorBuilder;
  final bool withOverlay;
  final Map<String, String>? headers;

  const AppImageWidget({
    super.key,
    this.path,
    this.pathsToPreview = const [],
    this.selectedIndex = 0,
    this.pathWithoutCompressing,
    this.tag,
    this.secondPath,
    this.fit = BoxFit.contain,
    this.keepOriginalColor,
    this.color,
    this.backgroundColor,
    this.width,
    this.height,
    this.scale = 1.0,
    this.fileWithPlaceholder = false,
    this.border,
    this.borderPadding,
    this.onPressed,
    this.isCircle = false,
    this.isRounded = false,
    this.radius = AppDimensions.radius08,
    this.borderRadius,
    this.disablePreview = true,
    this.isPadding = true,
    this.paddingValue = AppDimensions.zero,
    this.isCenter = true,
    this.errorBuilder,
    this.deleteCashAfter1Day = false,
    this.withOverlay = false,
    this.headers,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final heroTag = tag ?? UniqueKey();

    Widget? child;

    if (path?.startsWith('cover:') == true) {
      // Illustrated cover drawn in code (ads without photos, mock backend)
      child = AppGenerativeCoverWidget.fromPath(
        path!,
        width: width,
        height: height,
      );
    } else if (path?.isEmpty == true) {
      if (secondPath != null) {
        child = Image.asset(
          secondPath!,
          color: color,
          width: width,
          height: height,
          fit: fit,
          scale: scale,
        );
      } else {
        child = Padding(
          padding: isPadding
              ? EdgeInsets.only(
                  bottom: isCenter ? 0 : 70,
                )
              : EdgeInsets.zero,
          child: Center(
            child: Image.asset(
              appAssets.ad,
              width: width,
              height: height,
              scale: scale,
              fit: BoxFit.cover,
              // color: AppColors.gray01,
            ),
          ),
        );
      }
    } else if (path?.contains("http") == true) {
      child = CachedNetworkImage(
        httpHeaders: {
          'Accept': 'image/*, application/json',
          EnvConfigs.headerApplicationKey: EnvConfigs.headerApplicationValue,
          ...?headers,
        },
        cacheManager: CacheManager(
          Config(
            'cacheImages',
            stalePeriod: Duration(
              days: deleteCashAfter1Day ? 1 : 90,
            ),
          ),
        ),
        imageUrl: path!,
        fit: fit,
        height: height,
        width: width,
        color: color,
        placeholder: (
          BuildContext context,
          String url,
        ) {
          return LayoutBuilder(
            builder: (
              BuildContext context,
              constraints,
            ) {
              return Padding(
                padding: isPadding
                    ? EdgeInsets.only(
                        bottom: isCenter ? 0 : 70,
                      )
                    : EdgeInsets.zero,
                child: const Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.all(
                      AppDimensions.marginOrPadding08,
                    ),
                    child: AppProgressWidget(),
                  ),
                ),
              );
            },
          );
        },
        errorWidget: (
          BuildContext context,
          String url,
          Object error,
        ) {
          debugPrint(
            'Image error $error',
          );

          return LayoutBuilder(
            builder: (
              BuildContext context,
              constraints,
            ) {
              return Image.asset(
                appAssets.logoColored,
                width: 200,
                scale: scale,
              );
            },
          );
        },
      );
    } else if (path?.split(".").last == "svg") {
      child = SvgPicture.asset(
        path!,
        // colorFilter: color != null
        //     ? ColorFilter.mode(
        //         color!,
        //         BlendMode.clear,
        //       )
        //     : null,
        theme: SvgTheme(
          currentColor: color != null ? color! : Colors.black,
        ),
        color: color,
        width: width,
        height: height,
        fit: BoxFit.scaleDown,
      );
    } else if (path?.startsWith("asset") == true) {
      child = Image.asset(
        path!,
        color: color,
        width: width,
        height: height,
        fit: fit,
        scale: scale,
      );
    } else {
      child = fileWithPlaceholder
          ? FadeInImage(
              placeholderFit: BoxFit.scaleDown,
              placeholder: AssetImage(
                appAssets.logoWhite,
              ),
              image: FileImage(
                File(
                  path!,
                ),
                scale: scale,
              ),
              width: width,
              height: height,
              fit: fit,
            )
          : Image.file(
              File(
                path!,
              ),
              color: color,
              width: width,
              height: height,
              fit: fit,
              scale: scale,
              errorBuilder: errorBuilder,
            );
    }

    final effectiveBorderRadius = isCircle
        ? null
        : borderRadius ??
            (isRounded || radius > 0
                ? BorderRadius.all(
                    Radius.circular(
                      radius,
                    ),
                  )
                : null);

    return ClipRRect(
      borderRadius: effectiveBorderRadius ?? BorderRadius.zero,
      child: AppRippleWidget(
        radius: radius,
        onTap: (disablePreview && onPressed == null)
            ? null
            : () {
                if (onPressed != null) {
                  onPressed!();
                  return;
                }

                if (pathWithoutCompressing?.isEmpty == true || path?.isEmpty == true) {
                  return;
                }

                context.pushNamed(
                  AppRouterEnum.imagePreview.name,
                  extra: {
                    AppRouterKeys.path: pathWithoutCompressing ?? path!,
                    AppRouterKeys.pathsToPreview: pathsToPreview,
                    AppRouterKeys.selectedIndex: selectedIndex,
                    AppRouterKeys.heroTag: heroTag,
                    AppRouterKeys.color: color,
                    AppRouterKeys.headers: headers,
                  },
                );
              },
        child: Ink(
          width: width,
          height: height,
          padding: borderPadding,
          decoration: BoxDecoration(
            shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: effectiveBorderRadius,
            border: border,
            color: backgroundColor,
          ),
          child: Hero(
            tag: heroTag,
            child: SizedBox(
              width: width ?? context.width,
              height: height ?? context.height,
              child: Stack(
                children: [
                  // Image
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: effectiveBorderRadius ?? BorderRadius.zero,
                      child: Container(
                        padding: EdgeInsets.all(
                          paddingValue,
                        ),
                        child: child,
                      ),
                    ),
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
                            color: Colors.black38,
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
