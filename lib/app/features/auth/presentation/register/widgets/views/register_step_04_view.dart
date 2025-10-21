import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../hooks/register_residence_location_hook.dart';
import '../../hooks/register_username_hook.dart';
import '../../providers/register_controller_provider.dart';

class RegisterStep04View extends HookConsumerWidget {
  const RegisterStep04View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final residenceLocationTextEditingController = useRegisterResidenceLocation(
      ref: ref,
    );

    final isResidenceLocationValid = ref.watch(
      registerControllerProvider.select(
        (value) => value.isResidenceLocationValid,
      ),
    );

    final isResidenceLocationEmpty = ref
        .watch(
          registerControllerProvider.select(
            (value) => value.residenceLocation,
          ),
        )
        .isEmpty;

    return Column(
      children: [
        // Residence location
        Column(
          children: [
            // Field
            AppLabelValueWidget(
              label: context.localization.locationOfResidence,
              valueWidget: AppTextFieldWidget(
                textColor: isResidenceLocationValid ? context.theme.textTheme.bodyLarge!.color : context.theme.colorScheme.error,
                keyboardType: TextInputType.name,
                textAlign: TextAlign.start,
                textController: residenceLocationTextEditingController,
                prefixIconData: Icons.location_on_rounded,
                hintText: ' ',
              ),
              description: isResidenceLocationEmpty
                  ? null
                  : !isResidenceLocationValid
                      ? context.localization.invalidResidenceLocation
                      : null,
              descriptionColor: context.theme.colorScheme.error,
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding24,
            ),

            // Tip
            AppTextWidget(
              context.localization.locationOfResidenceHelpsShowingRelativeAds,
              fontSize: AppDimensions.fontSize14,
              textColor: AppColors.yellow01,
              textAlign: TextAlign.center,
              fontWeight: FontWeight.w800,
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        Row(
          spacing: AppDimensions.marginOrPadding10,
          children: [
            // Back
            Expanded(
              flex: 1,
              child: AppButtonWidget(
                text: context.localization.back,
                textColor: context.theme.colorScheme.onSurface,
                color: context.theme.colorScheme.surface,
                isGradient: false,
                onPressed: () {
                  final controller = ref.read(
                    registerControllerProvider.notifier,
                  );

                  controller.step04Back();
                },
              ),
            ),

            // Next
            Expanded(
              flex: 2,
              child: AppButtonWidget(
                text: context.localization.next,
                isGradient: false,
                onPressed: () {
                  final controller = ref.read(
                    registerControllerProvider.notifier,
                  );

                  controller.step04Next();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}