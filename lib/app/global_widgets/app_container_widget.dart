import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../l10n/providers/is_rtl_provider.dart';
import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import 'app_ripple_widget.dart';

class AppContainerWidget extends ConsumerWidget {
  final Widget? child;
  final Color? color;
  final double? height;
  final double? width;
  final double borderRadius;
  final bool shadowStart;
  final bool shadowTop;
  final bool shadowEnd;
  final bool shadowBottom;
  final Color shadowColor;
  final double shadowBlurRadius;
  final double shadowSpreadRadius;
  final bool radiusTopStart;
  final bool radiusTopEnd;
  final bool radiusBottomStart;
  final bool radiusBottomEnd;
  final void Function()? onTap;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final BoxDecoration? decoration;
  final BoxBorder? border;
  final BoxConstraints? constraints;

  const AppContainerWidget({
    super.key,
    this.child,
    this.color,
    this.height,
    this.width,
    this.borderRadius = AppDimensions.radius08,
    this.shadowStart = false,
    this.shadowTop = false,
    this.shadowEnd = false,
    this.shadowBottom = false,
    this.shadowColor = AppColors.gray08,
    this.shadowBlurRadius = AppDimensions.radius05,
    this.shadowSpreadRadius = 0.5,
    this.radiusTopStart = true,
    this.radiusTopEnd = true,
    this.radiusBottomStart = true,
    this.radiusBottomEnd = true,
    this.onTap,
    this.padding = const EdgeInsets.all(
      AppDimensions.marginOrPadding08,
    ),
    this.margin = const EdgeInsets.all(
      AppDimensions.zero,
    ),
    this.decoration,
    this.border,
    this.constraints,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isRtl = ref.watch(
      isRtlProvider,
    );

    final xOffsetFactor = isRtl ? -1.0 : 1.0;

    final borderRadiusDirectional = BorderRadiusDirectional.only(
      topStart: radiusTopStart
          ? Radius.circular(
              borderRadius,
            )
          : Radius.zero,
      topEnd: radiusTopEnd
          ? Radius.circular(
              borderRadius,
            )
          : Radius.zero,
      bottomStart: radiusBottomStart
          ? Radius.circular(
              borderRadius,
            )
          : Radius.zero,
      bottomEnd: radiusBottomEnd
          ? Radius.circular(
              borderRadius,
            )
          : Radius.zero,
    );

    return AppRippleWidget(
      onTap: onTap,
      child: Stack(
        children: [
          // Start
          if (shadowStart)
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: shadowBlurRadius,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor,
                      blurRadius: shadowBlurRadius,
                      spreadRadius: shadowSpreadRadius,
                      offset: Offset(
                        -4 * xOffsetFactor,
                        0,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Top
          if (shadowTop)
            PositionedDirectional(
              start: 0,
              top: 0,
              end: 0,
              child: Container(
                height: shadowBlurRadius,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor,
                      blurRadius: shadowBlurRadius,
                      spreadRadius: shadowSpreadRadius,
                      offset: const Offset(
                        0,
                        -4,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // End
          if (shadowEnd)
            PositionedDirectional(
              top: 0,
              end: 0,
              bottom: 0,
              child: Container(
                width: shadowBlurRadius,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor,
                      blurRadius: shadowBlurRadius,
                      spreadRadius: shadowSpreadRadius,
                      offset: Offset(
                        4 * xOffsetFactor,
                        0,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Bottom
          if (shadowBottom)
            PositionedDirectional(
              start: 0,
              end: 0,
              bottom: 0,
              child: Container(
                height: shadowBlurRadius,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  boxShadow: [
                    BoxShadow(
                      color: shadowColor,
                      blurRadius: shadowBlurRadius,
                      spreadRadius: shadowSpreadRadius,
                      offset: const Offset(
                        0,
                        4,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Child
          ClipRRect(
            borderRadius: borderRadiusDirectional,
            child: Container(
              constraints: constraints,
              padding: padding,
              margin: margin,
              height: height,
              width: width,
              decoration: decoration ??
                  BoxDecoration(
                    color: color ?? context.theme.colorScheme.surface,
                    border: border,
                    borderRadius: borderRadiusDirectional,
                  ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
