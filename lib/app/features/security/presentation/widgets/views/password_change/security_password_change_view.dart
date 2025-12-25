import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'security_password_change_current_passwod_wrong_view.dart';
import 'security_password_change_current_password_input_view.dart';
import 'security_password_change_new_password_input_view.dart';
import 'security_password_change_submit_view.dart';

class SecurityPasswordChangeView extends ConsumerWidget {
  const SecurityPasswordChangeView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        Align(
          alignment: Alignment.center,
          child: AppImageWidget(
            path: appAssets.pinCode,
            width: AppDimensions.width100,
            height: AppDimensions.height100,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Password title
        AppTextWidget(
          context.localization.password,
          textAlign: TextAlign.start,
          fontSize: AppDimensions.fontSize20,
          fontWeight: FontWeight.w800,
          textColor: context.theme.textTheme.bodySmall!.color,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Enter new password tip
        AppTextWidget(
          context.localization.enterANewAndSecurePasswordMakeSureItsNotUsedOnAnotherPlatform,
          textAlign: TextAlign.start,
          fontSize: AppDimensions.fontSize18,
          fontWeight: FontWeight.w600,
          textColor: context.theme.textTheme.bodySmall!.color,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // New password input
        const SecurityPasswordChangeNewPasswordInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Current password input
        const SecurityPasswordChangeCurrentPasswordInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Current password is wrong tip
        const SecurityPasswordChangeCurrentPasswordWrongView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // You will be logged out tip
        AppTextWidget(
          '${context.localization.note}: ',
          textAlign: TextAlign.center,
          textColor: AppColors.orange01,
          fontSize: AppDimensions.fontSize14,
          fontWeight: FontWeight.w800,
          children: [
            AppTextWidget(
              context.localization.youWillBeLoggedOutOfAllOtherLoggedInDevices,
              textAlign: TextAlign.center,
              textColor: AppColors.orange01,
              fontSize: AppDimensions.fontSize14,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Submit
        const SecurityPasswordChangeSubmitView(),
      ],
    );
  }
}