import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../providers/profile_controller_provider.dart';
import 'info/general/profile_general_info_image_uploading_view.dart';

class ProfileImageView extends HookConsumerWidget {
  const ProfileImageView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isUploading = ref.watch(
      profileControllerProvider.select(
        (value) => value.isUploading,
      ),
    );

    if (isUploading) {
      return const ProfileGeneralInfoImageUploadingView();
    }

    final imageState = useState<XFile?>(
      null,
    );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    final isEditingMode = ref.watch(
      profileControllerProvider.select(
        (value) => value.isEditingMode,
      ),
    );

    return Stack(
      children: [
        // Image
        Material(
          // elevation: AppDimensions.elevation02,
          elevation: 0,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: imageState.value == null
              ? AppIconWidget(
                  iconData: Icons.person,
                  size: AppDimensions.iconSize80,
                  color: context.theme.primaryColor,
                  withBackground: true,
                  backgroundSize: AppDimensions.iconSize100,
                  backgroundColor: AppColors.fillingSecondary,
                )
              : AppImageWidget(
                  path: imageState.value!.path,
                  height: AppDimensions.height100,
                  width: AppDimensions.width100,
                  isCircle: true,
                  isCenter: true,
                  fit: BoxFit.cover,
                  // fileWithPlaceholder: true, // ??
                  disablePreview: false,
                  // onPressed: !isEditingMode
                  //     ? null
                  //     : () async {
                  //         await context.showAppModalBottomSheet(
                  //           isScrollControlled: false,
                  //           widget: FilePickerSheetView(
                  //             onFilesSelected: (
                  //               List<XFile> files,
                  //             ) {
                  //               final controller = ref.read(
                  //                 profileControllerProvider.notifier,
                  //               );
                  //               controller.upload(
                  //                 files: files,
                  //                 onFailure: (
                  //                   String message,
                  //                   DialogTypeEnum dialogTypeEnum,
                  //                 ) async {
                  //                   await context.showAlertDialog(
                  //                     message: message,
                  //                     dialogTypeEnum: dialogTypeEnum,
                  //                     onOk: () {
                  //                       context.pop();
                  //                     },
                  //                   );
                  //                 },
                  //                 onSuccess: (Media media) {
                  //                   imageState.value = media;
                  //                 },
                  //               );
                  //             },
                  //           ),
                  //         );
                  //       },
                ),
        ),

        // Choose image
        PositionedDirectional(
          bottom: AppDimensions.zero,
          end: AppDimensions.zero,
          child: AppIconWidget(
            iconData: MdiIcons.camera,
            color: context.theme.colorScheme.onPrimary,
            size: AppDimensions.iconSize20,
            onTap: () async {
              await context.showAppModalBottomSheet(
                isScrollControlled: false,
                widget: FilePickerSheetView(
                  onFilesSelected: (
                    List<XFile> files,
                  ) async {
                    if (files.length > 1) {
                      return;
                    }

                    final xFile = files.first;

                    final controller = ref.read(
                      profileControllerProvider.notifier,
                    );
                    await controller.upload(
                      xFile: xFile,
                      onFailure: (
                        String message,
                        DialogTypeEnum dialogTypeEnum,
                      ) async {
                        await context.showAlertDialog(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                          onOk: () {
                            context.pop();
                          },
                        );
                      },
                      onSuccess: (
                        String message,
                      ) async {
                        imageState.value = xFile;

                        context.showToast(
                          message,
                        );
                      },
                    );
                  },
                ),
              );
            },
            withBackground: true,
            backgroundColor: context.theme.colorScheme.primary,
            backgroundSize: AppDimensions.iconSize30,
          ),
        ),

        // Delete image
        if (imageState.value != null && isEditingMode)
          PositionedDirectional(
            bottom: AppDimensions.zero,
            start: AppDimensions.zero,
            child: AppIconWidget(
              onTap: () {
                final controller = ref.read(
                  profileControllerProvider.notifier,
                );

                controller.deleteImage();

                imageState.value = null;
              },
              iconData: Icons.clear,
              color: context.theme.colorScheme.onPrimary,
              size: AppDimensions.iconSize20,
              withBackground: true,
              backgroundColor: AppColors.red01,
              backgroundSize: AppDimensions.iconSize30,
            ),
          ),
      ],
    );
  }
}