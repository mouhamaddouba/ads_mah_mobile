import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'hooks/code_scanner_controller_hook.dart';
import 'providers/code_scanner_controller_provider.dart';
import 'widgets/views/code_scanner_overlay_view.dart';
import 'widgets/views/code_scanner_tools_view.dart';

class CodeScannerContent extends HookConsumerWidget {
  const CodeScannerContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final controller = ref.read(
      codeScannerControllerProvider.notifier,
    );

    final codeScannerController = useCodeScannerController(
      ref: ref,
    );

    return Stack(
      children: [
        // Photo
        Positioned.fill(
          child: MobileScanner(
            controller: codeScannerController,
            onDetect: (BarcodeCapture barcodeCapture) {
              final code = ref
                  .read(
                    codeScannerControllerProvider,
                  )
                  .code;

              if (code == null) {
                final scannedCode = barcodeCapture.barcodes.firstOrNull?.rawValue;

                controller.updateCode(
                  value: scannedCode,
                );

                context.pop<String?>(
                  scannedCode,
                );
              }
            },
            overlayBuilder: (
              BuildContext context,
              BoxConstraints constraints,
            ) {
              return const Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  // Overlay
                  CodeScannerOverlayView(
                    overlayColour: Colors.black38,
                  ),

                  // Actions
                  CodeScannerToolsView(),
                ],
              );
            },
          ),
        ),

        //  Back
        PositionedDirectional(
          start: AppDimensions.marginOrPadding16,
          top: AppDimensions.marginOrPadding16 * 3,
          child: AppIconWidget(
            iconData: Icons.arrow_back_ios_new_rounded,
            color: AppColors.gray04,
            size: AppDimensions.iconSize26,
            withBackground: true,
            backgroundSize: AppDimensions.iconSize50,
            backgroundColor: AppColors.transparent,
            onTap: () {
              context.pop();
            },
          ),
        ),
      ],
    );
  }
}
