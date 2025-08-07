import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/confirm_account/providers/confirm_account_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'confirm_account_email_confirm_view.dart';
import 'confirm_account_phone_number_confirm_view.dart';
import 'confirm_account_submit_view.dart';

class ConfirmAccountContainerView extends ConsumerWidget {
  const ConfirmAccountContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final emailConfirmationRequired = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.emailConfirmationRequired,
      ),
    );

    final phoneConfirmationRequired = ref.watch(
      confirmAccountControllerProvider.select(
        (value) => value.phoneNumberConfirmationRequired,
      ),
    );

    return AppContainerWidget(
      color: context.theme.scaffoldBackgroundColor,
      borderRadius: AppDimensions.radius08,
      padding: EdgeInsetsDirectional.all(
        AppDimensions.marginOrPadding16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Title
          Align(
            alignment: AlignmentDirectional.topStart,
            child: AppTextWidget(
              context.localization.confirmAccount,
              textColor: context.theme.colorScheme.primary,
              fontSize: AppDimensions.fontSize20,
              fontWeight: FontWeight.w500,
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Email confirm
          if (emailConfirmationRequired)
            const ConfirmAccountEmailConfirmView().addMargin(
              bottom: AppDimensions.marginOrPadding16,
            ),

          // Phone number confirm
          if (phoneConfirmationRequired)
            const ConfirmAccountPhoneNumberConfirmView().addMargin(
              bottom: AppDimensions.marginOrPadding16,
            ),

          // Submit view
          const Center(
            child: ConfirmAccountSubmitView(),
          ),
        ],
      ),
    );
  }
}
