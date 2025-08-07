import 'package:flutter/material.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';

class CodeScannerAreaPainter extends CustomPainter {
  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    const tRadius = 3 * AppDimensions.radius20;

    final rect = Rect.fromLTWH(
      AppDimensions.width04,
      AppDimensions.width04,
      size.width - 2 * AppDimensions.width04,
      size.height - 2 * AppDimensions.width04,
    );

    final rRect = RRect.fromRectAndRadius(
      rect,
      const Radius.circular(
        AppDimensions.radius08,
      ),
    );

    const clippingRect0 = Rect.fromLTWH(
      0,
      0,
      tRadius,
      tRadius,
    );

    final clippingRect1 = Rect.fromLTWH(
      size.width - tRadius,
      0,
      tRadius,
      tRadius,
    );

    final clippingRect2 = Rect.fromLTWH(
      0,
      size.height - tRadius,
      tRadius,
      tRadius,
    );

    final clippingRect3 = Rect.fromLTWH(
      size.width - tRadius,
      size.height - tRadius,
      tRadius,
      tRadius,
    );

    final path = Path()
      ..addRect(
        clippingRect0,
      )
      ..addRect(
        clippingRect1,
      )
      ..addRect(
        clippingRect2,
      )
      ..addRect(
        clippingRect3,
      );

    canvas.clipPath(
      path,
    );

    canvas.drawRRect(
      rRect,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = AppDimensions.width02,
    );
  }

  @override
  bool shouldRepaint(
    CustomPainter oldDelegate,
  ) {
    return false;
  }
}
