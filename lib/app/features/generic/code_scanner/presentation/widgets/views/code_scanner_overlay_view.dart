import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

import '../../painters/code_scanner_area_painter.dart';

class CodeScannerOverlayView extends StatelessWidget with WidgetsBindingObserver {
  const CodeScannerOverlayView({
    super.key,
    required this.overlayColour,
  });

  final Color overlayColour;

  @override
  Widget build(BuildContext context) {
    final scanArea = context.width - AppDimensions.marginOrPadding32 * 3;

    return Stack(
      children: [
        // Overlay
        _buildOverlay(
          scanArea: scanArea,
        ),

        // Painter
        Align(
          alignment: Alignment.center,
          child: CustomPaint(
            foregroundPainter: CodeScannerAreaPainter(),
            child: SizedBox(
              width: scanArea + AppDimensions.marginOrPadding32,
              height: scanArea + AppDimensions.marginOrPadding32,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOverlay({
    required double scanArea,
  }) {
    return ColorFiltered(
      colorFilter: ColorFilter.mode(
        overlayColour,
        BlendMode.srcOut,
      ),
      child: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              color: AppColors.white01,
              backgroundBlendMode: BlendMode.dstOut,
            ),
          ),

          // Scan area
          Align(
            alignment: Alignment.center,
            child: Container(
              height: scanArea,
              width: scanArea,
              decoration: BoxDecoration(
                color: AppColors.white01,
                borderRadius: BorderRadius.circular(
                  AppDimensions.radius05,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
