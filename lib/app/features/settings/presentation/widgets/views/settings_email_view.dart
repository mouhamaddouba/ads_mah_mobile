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
import '../../../../auth/core/values/enums/auth_purpose_enum.dart';
import '../../../../auth/presentation/verification/widgets/views/verification_view.dart';
import '../../hooks/settings_email_hook.dart';
import '../../providers/settings_controller_provider.dart';
import 'settings_email_edit_steps_container.dart';

class SettingsEmailView extends ConsumerWidget {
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
              // Verified icon
              const AppIconWidget(
                iconData: Icons.verified_user_outlined,
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Email address
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: AppTextWidget(
                  user?.email ?? '',
                  textAlign: TextAlign.start,
                ),
              ),
            ],
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Edit steps container
          AppButtonWidget(
            text: context.localization.edit,
            // disabled: !inputIsValid,
            isGradient: false,
            onPressed: () {
              context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: SettingsEmailEditStepsContainer(),
              );
            },
          ),
        ],
      ),
    );
  }
}