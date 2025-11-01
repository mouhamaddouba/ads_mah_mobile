import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/security_controller_provider.dart';
import '../security_section_card_widget.dart';
import 'connected_devices/security_connected_devices_view.dart';

class SecurityConnectedDevicesSectionView extends ConsumerWidget {
  const SecurityConnectedDevicesSectionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final connectedDevices = ref.watch(
      securityControllerProvider.select(
        (value) => value.connectedDevices,
      ),
    );

    final isLoadingConnectedDevices = ref.watch(
      securityControllerProvider.select(
        (value) => value.isLoadingConnectedDevices,
      ),
    );

    final isDoingOperation = ref.watch(
      securityControllerProvider.select(
        (value) => value.isDoingOperation,
      ),
    );

    return SecuritySectionCardWidget(
      icon: Icons.devices,
      title: context.localization.connectedDevices,
      content: isLoadingConnectedDevices
          ? AppTextWidget(
              '${context.localization.processing}...',
              // textColor: context.theme.colorScheme.primary,
              fontWeight: FontWeight.w400,
              fontSize: AppDimensions.fontSize16,
            )
          : AppTextWidget(
              context.localization.thereAre,
              // textColor: context.theme.colorScheme.primary,
              fontWeight: FontWeight.w400,
              fontSize: AppDimensions.fontSize16,
              children: [
                AppTextWidget(
                  ' ( ${connectedDevices.length} )',
                  // textColor: context.theme.colorScheme.primary,
                  fontWeight: FontWeight.w800,
                  fontSize: AppDimensions.fontSize16,
                ),
                AppTextWidget(
                  ' ${context.localization.devicesConnectedToYourAccount}',
                  // textColor: context.theme.colorScheme.primary,
                  fontWeight: FontWeight.w400,
                  fontSize: AppDimensions.fontSize16,
                ),
              ],
            ),
      onTap: isDoingOperation
          ? null
          : () async {
              await context.showAlertDialog(
                dialogTypeEnum: DialogTypeEnum.neutral,
                onClose: () {},
                content: const SecurityConnectedDevicesView(),
              );
            },
    );
  }
}