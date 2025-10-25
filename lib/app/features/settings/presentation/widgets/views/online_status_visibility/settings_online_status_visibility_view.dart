import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_switch_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../auth/core/values/enums/auth_personal_title_enum.dart';
import '../../../providers/settings_controller_provider.dart';

class SettingsOnlineStatusVisibilityView extends HookConsumerWidget {
  const SettingsOnlineStatusVisibilityView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isOnlineVisible = ref.read(
      settingsControllerProvider.select(
        (value) => value.user.isOnlineVisible,
      ),
    );

    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        children: [
          // Online status visibility
          AppSwitchWidget(
            initialValue: isOnlineVisible,
            text: context.localization.onlineStatusVisibility,
            onChanged: (value) {
              final controller = ref.read(
                settingsControllerProvider.notifier,
              );
              final user = ref
                  .read(
                    settingsControllerProvider,
                  )
                  .user;
              controller.updateUser(
                user: user.copyWith(
                  isOnlineVisible: isOnlineVisible,
                ),
              );
            },
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Tip
          AppTextWidget(
            context.localization.onlineStatusVisibilityTip,
            fontSize: AppDimensions.fontSize14,
            textColor: AppColors.yellow01,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w800,
          ),
        ],
      ),
    );
  }
}