import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/code_scanner_controller_provider.dart';

class CodeScannerToolsView extends ConsumerWidget {
  const CodeScannerToolsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Padding(
      padding: const EdgeInsets.all(
        AppDimensions.marginOrPadding40,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Torch
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final isFlashOn = ref.watch(
                codeScannerControllerProvider.select(
                  (value) => value.isFlashOn,
                ),
              );

              return AppIconWidget(
                iconPath: isFlashOn ? AppAssets.boltSolid : AppAssets.boltBordered,
                onTap: () async {
                  final controller = ref.read(
                    codeScannerControllerProvider.notifier,
                  );

                  controller.updateTorchState();
                },
                withBorder: true,
                enableBackgroundColor: false,
                withBackground: true,
                backgroundSize: AppDimensions.iconSize50,
                ignoreColor: true,
              );
            },
          ),

          // Switch camera
          // Consumer(
          //   builder: (
          //     BuildContext context,
          //     WidgetRef ref,
          //     Widget? child,
          //   ) {
          //     final isFrontCamera = ref.watch(
          //       codeScannerControllerProvider.select(
          //         (value) => value.isFrontCamera,
          //       ),
          //     );
          //
          //     return AppIconWidget(
          //       iconPath: AppAssets.cameraSwitchLight,
          //       // iconData: isFrontCamera ? Icons.camera_front : Icons.camera_rear,
          //       onTap: () async {
          //         final controller = ref.read(
          //           codeScannerControllerProvider.notifier,
          //         );
          //
          //         controller.toggleIsFrontCamera();
          //       },
          //       size: AppDimensions.iconSize30,
          //       backgroundColor: AppColors.backgroundLight,
          //       withBorder: true,
          //       enableBackgroundColor: false,
          //       withBackground: true,
          //       backgroundSize: AppDimensions.iconSize50,
          //       ignoreColor: true,
          //     );
          //   },
          // ),
        ],
      ),
    );
  }
}
