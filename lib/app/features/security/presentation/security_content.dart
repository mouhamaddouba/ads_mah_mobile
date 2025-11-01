import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/security/presentation/widgets/views/security_account_protection_level_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/security_controller_provider.dart';
import 'widgets/views/security_connected_devices_section_view.dart';
import 'widgets/views/security_password_change_section_view.dart';
import 'widgets/views/security_two_factor_authentication_section_view.dart';

class SecurityContent extends ConsumerWidget {
  const SecurityContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingUser = ref.watch(
      securityControllerProvider.select(
        (value) => value.isLoadingUser,
      ),
    );

    if (isLoadingUser) {
      return Center(
        child: AppProgressWidget(),
      );
    }

    return ListView(
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding24,
      ),
      children: const [
        // Account security level
        SecurityAccountProtectionLevelView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding50,
        ),

        // Password
        SecurityPasswordSectionView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Two factor authentication
        SecurityTwoFactorAuthenticationSectionView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Connected devices
        SecurityConnectedDevicesSectionView(),
      ],
    );
  }
}