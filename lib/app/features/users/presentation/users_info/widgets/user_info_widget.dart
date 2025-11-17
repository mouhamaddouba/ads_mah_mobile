import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../view_models/user_info_view_model.dart';

class UserInfoWidget extends ConsumerWidget {
  final UserInfoViewModel viewModel;

  const UserInfoWidget({
    super.key,
    required this.viewModel,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final profilePictureUri = viewModel.data.profilePictureUri;

    return AppContainerWidget(
      child: Row(
        children: [
          // Avatar
          if (profilePictureUri == null)
            AppIconWidget(
              iconData: Icons.person,
              size: AppDimensions.iconSize80,
              color: context.theme.primaryColor,
              withBackground: true,
              backgroundSize: AppDimensions.iconSize100,
              backgroundColor: AppColors.fillingSecondary,
            ),
          if (profilePictureUri != null)
            AppImageWidget(
              path: profilePictureUri,
              height: AppDimensions.height100,
              width: AppDimensions.width100,
              isCircle: true,
              isCenter: true,
              fit: BoxFit.cover,
              disablePreview: false,
            ),
        ],
      ),
      onTap: () {},
    );
  }
}