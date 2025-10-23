import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/settings/presentation/widgets/views/settings_residence_location_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_gender_picker_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/core/values/enums/auth_personal_title_enum.dart';
import 'providers/settings_controller_provider.dart';
import 'widgets/views/settings_account_information_view.dart';
import 'widgets/views/settings_delete_account_view.dart';
import 'widgets/views/settings_email_view.dart';
import 'widgets/views/settings_online_status_visibility_view.dart';

class SettingsContent extends ConsumerWidget {
  const SettingsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref.watch(
      settingsControllerProvider.select(
        (value) => value.user,
      ),
    );

    return Scaffold(
      backgroundColor: context.backgroundForSplashAndAuthPages,
      body: ListView(
        padding: EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding24,
        ),
        children: [
          // Account information title
          AppTextWidget(
            context.localization.accountInformation,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            textColor: context.theme.textTheme.headlineSmall!.color,
            maxLines: 1,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Account information settings
          SettingsAccountInformationView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Location of residence title
          AppTextWidget(
            context.localization.locationOfResidence,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            textColor: context.theme.textTheme.headlineSmall!.color,
            maxLines: 1,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Residence location settings
          SettingsResidenceLocationView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Email title
          AppTextWidget(
            context.localization.email,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            textColor: context.theme.textTheme.headlineSmall!.color,
            maxLines: 1,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Email settings
          SettingsEmailView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Online status visibility title
          AppTextWidget(
            context.localization.onlineStatusVisibility,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            textColor: context.theme.textTheme.headlineSmall!.color,
            maxLines: 1,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Online status visibility settings
          SettingsOnlineStatusVisibilityView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Delete account title
          AppTextWidget(
            context.localization.deleteAccount,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            textColor: context.theme.textTheme.headlineSmall!.color,
            maxLines: 1,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Online status visibility settings
          SettingsDeleteAccountView(),
        ],
      ),
    );
  }
}