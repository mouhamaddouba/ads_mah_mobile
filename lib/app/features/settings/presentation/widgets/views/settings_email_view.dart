import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_pincode_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../hooks/settings_email_hook.dart';
import '../../providers/settings_controller_provider.dart';

class SettingsEmailView extends HookConsumerWidget {
  const SettingsEmailView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref
        .read(
          settingsControllerProvider,
        )
        .user;

    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          Row(
            children: [
              AppIconWidget(
                iconData: Icons.verified_user_outlined,
              ),

              Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Email address
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppTextWidget(
                  user?.email ?? 'mouhammad2010@hotmail.com',
                  textAlign: TextAlign.start,
                ),
              ),
            ],
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Edit
          AppButtonWidget(
            text: context.localization.edit,
            // disabled: !inputIsValid,
            isGradient: false,
            onPressed: () {
              final controller = ref.read(
                settingsControllerProvider.notifier,
              );

              context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: AppContainerWidget(
                  color: context.theme.scaffoldBackgroundColor,
                  borderRadius: AppDimensions.radius08,
                  padding: const EdgeInsetsDirectional.all(
                    AppDimensions.marginOrPadding16,
                  ),
                  child: Column(
                    children: [
                      // We sent you a 6-digits verification code
                      AppImageWidget(
                        path: ref
                            .read(
                              appAssetsProvider,
                            )
                            .pincode,
                        width: 100,
                        height: 100,
                      ),

                      // Space
                      const Gap(
                        AppDimensions.marginOrPadding24,
                      ),

                      // We sent you a 6-digit code
                      AppTextWidget(
                        textAlign: TextAlign.center,
                        context.localization.weSentASixDigitCodeToYourEmail,
                        fontSize: AppDimensions.fontSize14,
                        fontWeight: FontWeight.w800,
                        textColor: AppColors.yellow01,
                      ),

                      // Space
                      const Gap(
                        AppDimensions.marginOrPadding24,
                      ),

                      // Pincode
                      AppPincodeWidget(
                        controller: TextEditingController(),
                        textDirection: TextDirection.ltr,
                        // enabled: !canInputInPincode,
                        // length: AuthLengths.pincodeLength,
                        // onCompleted: (value) {
                        //   final controller = ref.read(
                        //     registerControllerProvider.notifier,
                        //   );
                        //
                        //   controller.step02Next();
                        // },
                      ),

                      // CONTINUE HERE
                      // ADD THE REST OF PINCODE CONFIGURATION LIKE RESEND AND LOADING FROM REGISTER STEP02
                    ],
                  ),
                ),
              );

              // controller.step03Next();
            },
          ),
        ],
      ),
    );
  }
}