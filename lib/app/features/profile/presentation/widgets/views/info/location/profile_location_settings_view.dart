import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/location_selector/presentation/widgets/location_selector_widget.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileLocationSettingsView extends ConsumerWidget {
  const ProfileLocationSettingsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(profileControllerProvider.notifier);
    final state = ref.watch(profileControllerProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
          context.localization.locationOfResidence,
          style: context.theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const Gap(AppDimensions.height10),

        const Divider(),

        const Gap(AppDimensions.height10),

        // Location Selector
        AppLabelValueWidget(
          label: context.localization.locationOfResidence,
          valueWidget: LocationSelectorWidget(
            initialSelection: state.locationSelection,
            onChanged: (selection) {
              controller.updateLocationSelection(selection: selection);
            },
          ),
        ),

        const Gap(AppDimensions.height16),

        // Save Button
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: AppButtonWidget(
            text: state.isLoading ? '' : context.localization.saveChanges,
            icon: !state.isLoading
                ? null
                : AppProgressWidget(
                    size: AppDimensions.circleSize20,
                    lineWidth: AppDimensions.thickness03,
                    color: context.theme.colorScheme.onSurface,
                  ),
            onPressed: state.isLoading
                ? null
                : () {
                    controller.updateLocation(
                      onFailure: (message, dialogTypeEnum) async {
                        await context.showAlertDialog<void>(
                          message: message,
                          dialogTypeEnum: dialogTypeEnum,
                          onOk: () {
                            context.pop();
                          },
                        );
                      },
                      onSuccess: (message) {
                        context.showToast(message);
                      },
                    );
                  },
            width: 150,
          ),
        ),
      ],
    );
  }
}
