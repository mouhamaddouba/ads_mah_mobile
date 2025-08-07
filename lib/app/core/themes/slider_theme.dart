import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';

import '../values/app_colors.dart';
import '../values/constants/app_constants.dart';

class AppSliderTrackShape extends SliderTrackShape {
  final Color primaryColor;
  final double visibleRatio;

  const AppSliderTrackShape({
    required this.primaryColor,
    this.visibleRatio = 1 / 4,
  });

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackWidth = parentBox.size.width;
    final trackHeight = parentBox.size.height;

    final invisibleRatio = 1 - visibleRatio;

    final visibleHeight = trackHeight * visibleRatio;
    final invisibleHeight = trackHeight * invisibleRatio;

    final trackLeft = offset.dx;
    final trackTop = offset.dy + invisibleHeight;

    return Rect.fromLTWH(
      trackLeft,
      trackTop,
      trackWidth,
      visibleHeight,
    );
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool? isEnabled,
    bool? isDiscrete,
    required TextDirection textDirection,
  }) {
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled ?? false,
      isDiscrete: isDiscrete ?? false,
    );

    final paint = Paint();

    const opacity = AppConstants.opacity_07;

    final activeColor = primaryColor.applyOpacity(
      value: opacity,
    );
    final inactiveColor = AppColors.gray05.applyOpacity(
      value: opacity,
    );

    final Color firstColor;
    final Color secondColor;

    final midpoint = thumbCenter.dx / parentBox.size.width;

    double startLeft;
    double startRight;
    double endLeft;
    double endRight;

    if (textDirection == TextDirection.rtl) {
      startLeft = trackRect.left + trackRect.width * midpoint;
      startRight = trackRect.left;
      endLeft = trackRect.left + trackRect.width * midpoint;
      endRight = trackRect.right;

      firstColor = inactiveColor;
      secondColor = activeColor;
    } else {
      startLeft = trackRect.left;
      startRight = trackRect.left + trackRect.width * midpoint;
      endLeft = trackRect.left + trackRect.width * midpoint;
      endRight = trackRect.right;

      firstColor = activeColor;
      secondColor = inactiveColor;
    }

    paint.color = firstColor;
    context.canvas.drawRect(
      Rect.fromLTRB(
        startLeft,
        trackRect.top,
        startRight,
        trackRect.bottom,
      ),
      paint,
    );

    paint.color = secondColor;
    context.canvas.drawRect(
      Rect.fromLTRB(
        endLeft,
        trackRect.top,
        endRight,
        trackRect.bottom,
      ),
      paint,
    );
  }
}

class AppSliderThumbShape extends RoundSliderThumbShape {
  const AppSliderThumbShape({
    super.enabledThumbRadius = AppDimensions.radius08,
  });

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    super.paint(
      context,
      center.translate(
        // -(value - 0.5) / 0.5 * enabledThumbRadius,
        0.0,
        0.0,
      ),
      activationAnimation: activationAnimation,
      enableAnimation: enableAnimation,
      isDiscrete: isDiscrete,
      labelPainter: labelPainter,
      parentBox: parentBox,
      sliderTheme: sliderTheme,
      textDirection: textDirection,
      value: value,
      textScaleFactor: textScaleFactor,
      sizeWithOverflow: sizeWithOverflow,
    );
  }
}

class AppSliderOverlayShape extends RoundSliderOverlayShape {
  final double thumbRadius;

  const AppSliderOverlayShape({
    this.thumbRadius = AppDimensions.radius16,
  });

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    super.paint(
      context,
      center.translate(
        // -(value - 0.5) / 0.5 * thumbRadius,
        0.0,
        0.0,
      ),
      activationAnimation: activationAnimation,
      enableAnimation: enableAnimation,
      isDiscrete: isDiscrete,
      labelPainter: labelPainter,
      parentBox: parentBox,
      sliderTheme: sliderTheme,
      textDirection: textDirection,
      value: value,
      textScaleFactor: textScaleFactor,
      sizeWithOverflow: sizeWithOverflow,
    );
  }
}
