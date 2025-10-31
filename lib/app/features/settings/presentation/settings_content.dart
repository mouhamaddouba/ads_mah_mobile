import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/settings/presentation/widgets/views/residence_location/settings_residence_location_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_divider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/settings_controller_provider.dart';
import 'widgets/views/account_information/settings_account_information_view.dart';
import 'widgets/views/delete_account/settings_delete_account_view.dart';
import 'widgets/views/email/settings_email_view.dart';
import 'widgets/views/online_status_visibility/settings_online_status_visibility_view.dart';

class SettingsContent extends ConsumerWidget {
  const SettingsContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      settingsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    if (isLoading) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    return ListView(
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
        const SettingsAccountInformationView(),

        // Divider
        AppDividerWidget(
          color: context.theme.colorScheme.onSurface,
          top: AppDimensions.marginOrPadding24,
          bottom: AppDimensions.marginOrPadding24,
          height: AppDimensions.marginOrPadding24,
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
        const SettingsResidenceLocationView(),

        // Divider
        AppDividerWidget(
          color: context.theme.colorScheme.onSurface,
          top: AppDimensions.marginOrPadding24,
          bottom: AppDimensions.marginOrPadding24,
          height: AppDimensions.marginOrPadding24,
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
        const SettingsEmailView(),

        // Divider
        AppDividerWidget(
          color: context.theme.colorScheme.onSurface,
          top: AppDimensions.marginOrPadding24,
          bottom: AppDimensions.marginOrPadding24,
          height: AppDimensions.marginOrPadding24,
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
        const SettingsOnlineStatusVisibilityView(),

        // Divider
        AppDividerWidget(
          color: context.theme.colorScheme.onSurface,
          top: AppDimensions.marginOrPadding24,
          bottom: AppDimensions.marginOrPadding24,
          height: AppDimensions.marginOrPadding24,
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

        // Delete account
        const SettingsDeleteAccountView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),
      ],
    );
  }
}