import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_image_video_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/constants/auth_constants.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../providers/profile_controller_provider.dart';

class ProfileImageAddView extends ConsumerWidget {
  const ProfileImageAddView({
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

    // Loading
    if (isEditing) {
      return const AppProgressWidget(
        size: AppDimensions.circleSize70,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image placeholder
        Align(
          alignment: AlignmentDirectional.center,
          child: Material(
            // elevation: AppDimensions.elevation02,
            elevation: 0,
            shape: const CircleBorder(),
            clipBehavior: Clip.antiAlias,
            child: AppImageWidget(
              path: appAssets.user,
              backgroundColor: AppColors.gray10,
              isPadding: true,
              paddingValue: AppDimensions.marginOrPadding30,
              fit: BoxFit.cover,
              isRounded: true,
              isCircle: true,
              isCenter: true,
              height: AppDimensions.height150,
              width: AppDimensions.width150,
              // fileWithPlaceholder: true, // ??
              disablePreview: true,
            ),
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Title
        AppTextWidget(
          context.localization.profilePicture,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Tip
        AppTextWidget(
          context.localization.addingAProfilePictureHelpsEnhancingTrustWhenDealingWithOtherUsers,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Tip
        AppTextWidget(
          context.localization.yourProfilePictureNeedsToFollowTheCommonCommunityRules,
          textColor: AppColors.gray02,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Tip
        AppTextWidget(
          '${context.localization.acceptedFormats}: jpeg ${context.localization.comma} jpg ${context.localization.comma} png',
          textColor: AppColors.gray02,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Tip
        AppTextWidget(
          '${context.localization.profilePictureMaxSize}: ${AuthConstants.profilePictureFileMaxSizeMegaBytes} ${context.localization.megaBytes}',
          textColor: AppColors.gray02,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Add image
        AppButtonWidget(
          text: context.localization.addImage,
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
    );
  }
}