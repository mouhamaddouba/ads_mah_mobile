import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_user_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/riverpod/app_async_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'profile_image_add_view.dart';
import 'profile_image_edit_view.dart';

class ProfileImageView extends ConsumerWidget {
  const ProfileImageView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final isEditing = ref.watch(
    //   profileControllerProvider.select(
    //     (value) => value.isEditing,
    //   ),
    // );

    // if (isEditing) {
    //   return const ProfileGeneralInfoImageUploadingView();
    // }

    // final isEditingMode = ref.watch(
    //   profileControllerProvider.select(
    //     (value) => value.isEditingMode,
    //   ),
    // );

    final appAssets = ref.read(
      appAssetsProvider,
    );

    // final user = ref.watch(
    //   profileControllerProvider.select(
    //     (value) => value.user,
    //   ),
    // );

    final asyncAuthUser = ref.watch(
      authUserProvider,
    );

    return AppAsyncValueWidget(
      value: asyncAuthUser,
      data: (
        AuthUserData? authUser,
      ) {
        final profilePictureUrl = authUser?.profilePictureFullUrl;

        return Stack(
          children: [
            // Image
            Material(
              // elevation: AppDimensions.elevation02,
              elevation: 0,
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: AppImageWidget(
                path: profilePictureUrl ?? appAssets.user,
                backgroundColor: profilePictureUrl != null ? null : AppColors.gray10,
                isPadding: profilePictureUrl == null,
                paddingValue:
                    profilePictureUrl != null ? AppDimensions.zero : AppDimensions.marginOrPadding20,
                fit: BoxFit.cover,
                isRounded: true,
                isCircle: true,
                isCenter: true,
                height: AppDimensions.height100,
                width: AppDimensions.width100,
                // fileWithPlaceholder: true, // ??
                disablePreview: false,
              ),
            ),

            // Add/Edit image
            PositionedDirectional(
              bottom: AppDimensions.zero,
              end: AppDimensions.zero,
              child: Container(
                width: AppDimensions.width30,
                height: AppDimensions.height30,
                padding: EdgeInsetsDirectional.zero,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.circular(
                    AppDimensions.radius30,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gray08,
                      spreadRadius: AppDimensions.radius05,
                      blurRadius: AppDimensions.radius05,
                    ),
                  ],
                ),
                child: AppIconWidget(
                  iconData: profilePictureUrl == null ? Icons.add : Icons.edit_outlined,
                  withBackground: true,
                  backgroundColor: context.theme.colorScheme.surface,
                  backgroundSize: AppDimensions.iconSize30,
                  color: context.theme.colorScheme.onSurface,
                  size: AppDimensions.iconSize20,
                  onTap: () async {
                    await context.showAlertDialog(
                      dialogTypeEnum: DialogTypeEnum.neutral,
                      content: profilePictureUrl == null
                          ? const ProfileImageAddView()
                          : const ProfileImageEditView(),
                      onClose: () {},
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}