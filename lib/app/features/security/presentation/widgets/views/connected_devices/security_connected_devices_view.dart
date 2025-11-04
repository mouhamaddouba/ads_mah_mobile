import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../providers/security_controller_provider.dart';
import '../../connected_devices/security_connected_devices_device_card_widget.dart';

class SecurityConnectedDevicesView extends ConsumerWidget {
  const SecurityConnectedDevicesView({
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

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Align(
            alignment: Alignment.center,
            child: AppImageWidget(
              path: appAssets.devices,
              width: AppDimensions.width100,
              height: AppDimensions.height100,
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Connected devices title
          AppTextWidget(
            context.localization.connectedDevices,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize20,
            fontWeight: FontWeight.w800,
            textColor: context.theme.textTheme.bodySmall!.color,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // This is a list of your devices tip
          AppTextWidget(
            context.localization.thisIsAListOfYourDevices,
            textAlign: TextAlign.start,
            fontSize: AppDimensions.fontSize16,
            fontWeight: FontWeight.w400,
            textColor: context.theme.textTheme.bodySmall!.color,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Connected devices cards
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final connectedDevices = [
                ...ref.watch(
                  securityControllerProvider.select(
                    (value) => value.connectedDevices,
                  ),
                )
              ]..sort(
                  (a, b) {
                    if (b.isCurrentDevice) return 1;
                    if (a.isCurrentDevice) return -1;
                    return 0;
                  },
                );

              return ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: connectedDevices.length,
                padding: EdgeInsetsDirectional.zero,
                itemBuilder: (
                  BuildContext context,
                  int index,
                ) {
                  final connectedDevice = connectedDevices[index];

                  return SecurityConnectedDevicesDeviceCardWidget(
                    connectedDevice: connectedDevice,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}