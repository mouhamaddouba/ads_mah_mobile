import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/devices/domain/entities/device.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../devices/core/values/enums/device_type_enum.dart';
import '../../providers/security_controller_provider.dart';

class SecurityConnectedDevicesDeviceCardWidget extends StatelessWidget {
  final Device connectedDevice;

  const SecurityConnectedDevicesDeviceCardWidget({
    super.key,
    required this.connectedDevice,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      // shadowTop: true,
      // shadowBottom: true,
      // shadowStart: true,
      // shadowEnd: true,
      width: double.infinity,
      // color: context.theme.cardColor,
      color: AppColors.fillingSecondary,
      borderRadius: AppDimensions.radius08,
      padding: const EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding10,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Icon
                    AppIconWidget(
                      iconData: connectedDevice.deviceType == DeviceTypeEnum.desktop
                          ? Icons.monitor
                          : MdiIcons.cellphone,
                      size: AppDimensions.iconSize16,
                      color: context.theme.colorScheme.onSurface,
                    ),

                    // Space
                    const Gap(
                      AppDimensions.marginOrPadding10,
                    ),

                    // Device name
                    Expanded(
                      child: AppTextWidget(
                        connectedDevice.name,
                        // textColor: context.theme.colorScheme.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: AppDimensions.fontSize16,
                      ),
                    ),
                  ],
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Time
                AppTextWidget(
                  connectedDevice.time,
                  // textColor: context.theme.colorScheme.primary,
                  fontWeight: FontWeight.w400,
                  fontSize: AppDimensions.fontSize16,
                ),
              ],
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Disconnect button or current device label
          SizedBox(
            width: AppDimensions.width80,
            child: Center(
              // child: connectedDevice.name == 'Windows - Chrome'
              child: connectedDevice.isCurrentDevice
                  ? AppTextWidget(
                      context.localization.currentDevice,
                      fontSize: AppDimensions.fontSize10,
                      fontWeight: FontWeight.w700,
                    )
                  : Consumer(
                      builder: (
                        BuildContext context,
                        WidgetRef ref,
                        Widget? child,
                      ) {
                        final isDeletingThisDevice = ref.watch(
                          securityControllerProvider.select(
                            (value) =>
                                value.isLoadingConnectedDevices &&
                                value.connectedDeviceIdBeingDeleted == connectedDevice.id,
                          ),
                        );

                        if (isDeletingThisDevice) {
                          return AppProgressWidget(
                            size: AppDimensions.circleSize20,
                          );
                        }

                        return AppButtonWidget(
                          isGradient: false,
                          text: context.localization.disconnect,
                          fontSize: AppDimensions.fontSize10,
                          height: AppDimensions.height26,
                          radius: AppDimensions.radius06,
                          onPressed: () async {
                            final controller = ref.read(
                              securityControllerProvider.notifier,
                            );
                            await controller.deleteConnectedDevice(
                              deviceId: connectedDevice.id,
                              onSuccess: (
                                String message,
                              ) async {
                                context.showToast(
                                  message,
                                );
                              },
                              onFailure: (
                                String message,
                                DialogTypeEnum dialogTypeEnum,
                              ) async {},
                            );
                          },
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    ).addMargin(
      top: AppDimensions.marginOrPadding10,
    );
  }
}