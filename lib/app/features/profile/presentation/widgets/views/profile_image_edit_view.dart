import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../providers/profile_controller_provider.dart';

class ProfileImageEditView extends ConsumerWidget {
  const ProfileImageEditView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isEditing = ref.watch(
      profileControllerProvider.select(
        (value) => value.isEditing,
      ),
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    final user = ref.watch(
      profileControllerProvider.select(
        (value) => value.user,
      ),
    );

    final image = user?.profilePictureFullUrl;

    // Loading
    if (isEditing) {
      return const AppProgressWidget(
        size: AppDimensions.circleSize70,
      );
    }

    return Column(
      children: [
        // Image
        Material(
          // elevation: AppDimensions.elevation02,
          elevation: 0,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: AppImageWidget(
            path: image ?? appAssets.user,
            backgroundColor: image != null ? null : AppColors.gray10,
            isPadding: image == null,
            paddingValue: image != null ? AppDimensions.zero : AppDimensions.marginOrPadding20,
            fit: BoxFit.cover,
            isRounded: true,
            isCircle: true,
            isCenter: true,
            height: AppDimensions.height150,
            width: AppDimensions.width150,
            // fileWithPlaceholder: true, // ??
            disablePreview: false,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Remove image
            AppButtonWidget(
              text: context.localization.removeImage,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding10,
              ),
              textColor: context.theme.colorScheme.onSurface,
              color: context.theme.colorScheme.secondary,
              isGradient: false,
              onPressed: () async {
                final controller = ref.read(
                  profileControllerProvider.notifier,
                );
                await controller.deleteProfilePicture(
                  context: context,
                );
              },
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Change image
            AppButtonWidget(
              text: context.localization.changeImage,
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppDimensions.marginOrPadding10,
              ),
              isGradient: false,
              onPressed: () async {
                await context.showAppModalBottomSheet(
                  isScrollControlled: false,
                  widget: FilePickerSheetView(
                    onFilesSelected: (
                      List<XFile> files,
                    ) async {
                      if (files.length > 1) {
                        return;
                      }

                      final edited = files.first;

                      final cropped = await AppImageVideoUtils.cropImageWithImageCropper(
                        file: edited,
                      );

                      if (cropped == null) {
                        context.showToast(
                          context.localization.someErrorHappened,
                        );

                        return;
                      }

                      final croppedXFile = XFile(
                        cropped.path,
                      );

                      final controller = ref.read(
                        profileControllerProvider.notifier,
                      );
                      await controller.updateProfilePicture(
                        context: context,
                        xFile: croppedXFile,
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}