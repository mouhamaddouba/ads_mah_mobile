import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/image_cropper_controller_provider.dart';

class ImageCropperContent extends ConsumerWidget {
  const ImageCropperContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final cropController = ref.read(
      imageCropperControllerProvider.select(
        (value) => value.cropController,
      ),
    );

    final isLoading = ref.watch(
      imageCropperControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final croppedImageBytes = ref.watch(
      imageCropperControllerProvider.select(
        (value) => value.croppedImageBytes,
      ),
    );

    // Loading
    if (isLoading) {
      return const Center(
        child: AppProgressWidget(),
      );
    }

    return AppContainerWidget(
      borderRadius: AppDimensions.zero,
      padding: const EdgeInsetsDirectional.symmetric(
        vertical: AppDimensions.marginOrPadding08,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Image
          SizedBox(
            width: double.infinity,
            height: AppDimensions.height500,
            child: Crop(
              controller: cropController,
              interactive: true,
              fixCropRect: true,
              withCircleUi: true,
              filterQuality: FilterQuality.high,
              image: croppedImageBytes,
              onCropped: (
                CropResult result,
              ) {
                final controller = ref.read(
                  imageCropperControllerProvider.notifier,
                );
                controller.onCropped(
                  result: result,
                );
              },
              // null = freeform
              aspectRatio: 1,
              baseColor: AppColors.black00,
              maskColor: AppColors.black00.applyOpacity(
                value: 0.5,
              ),
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Crop button
          AppButtonWidget(
            text: context.localization.crop,
            isGradient: false,
            onPressed: () async {
              final controller = ref.read(
                imageCropperControllerProvider.notifier,
              );
              controller.crop();
            },
          ).addMargin(
            start: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}