import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/confirm_account_controller_provider.dart';
import 'confirm_account_email_confirmation_code_field_view.dart';
import 'confirm_account_resend_email_timer_view.dart';

class ConfirmAccountEmailConfirmView extends StatelessWidget {
  const ConfirmAccountEmailConfirmView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        AppLabelValueWidget(
          label: context.localization.emailConfirmation,
          valueWidget: Row(
            children: [
              // Email confirm code field
              const Expanded(
                child: ConfirmAccountEmailConfirmationCodeFieldView(),
              ),

              // Space
              const Gap(
                AppDimensions.marginOrPadding10,
              ),

              // Confirm email button
              Consumer(
                builder: (
                  BuildContext context,
                  WidgetRef ref,
                  Widget? child,
                ) {
                  final isEmailConfirmed = ref.watch(
                    confirmAccountControllerProvider.select(
                      (value) => value.isEmailConfirmed,
                    ),
                  );

                  final controller = ref.read(
                    confirmAccountControllerProvider.notifier,
                  );

                  return AppRippleWidget(
                    onTap: () {
                      if (!isEmailConfirmed) {
                        controller.confirm(
                          byEmail: true,
                          onFailure: (
                            String message,
                            DialogTypeEnum dialogTypeEnum,
                          ) async {
                            await context.showAlertDialog(
                              message: message,
                              dialogTypeEnum: dialogTypeEnum,
                              onOk: () {
                                context.pop();
                              },
                            );
                          },
                        );
                      }
                    },
                    child: AppContainerWidget(
                      color: isEmailConfirmed ? context.theme.disabledColor : context.theme.colorScheme.primary,
                      height: AppDimensions.height50,
                      width: AppDimensions.width50,
                      borderRadius: AppDimensions.radius08,
                      padding: const EdgeInsetsDirectional.all(
                        AppDimensions.marginOrPadding10,
                      ),
                      child: Consumer(
                        builder: (
                          BuildContext context,
                          WidgetRef ref,
                          Widget? child,
                        ) {
                          final isConfirmingEmail = ref.watch(
                            confirmAccountControllerProvider.select(
                              (value) => value.isConfirmingEmail,
                            ),
                          );

                          return isConfirmingEmail
                              ? AppProgressWidget(
                                  color: context.theme.colorScheme.onPrimary,
                                )
                              : AppIconWidget(
                                  iconData: isEmailConfirmed ? Icons.check : Icons.arrow_forward,
                                  color: context.theme.colorScheme.onPrimary,
                                );
                        },
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          isRequired: true,
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Resend code
        const ConfirmAccountResendEmailTimerView(),
      ],
    );
  }
}
