import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'register_fields_view.dart';
import 'register_role_view.dart';
import 'register_submit_view.dart';

class RegisterContainerView extends StatelessWidget {
  const RegisterContainerView({
    super.key,
  });

  @override
  Widget build(BuildContext context,) {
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
              context.localization.createAccount,
              textColor: context.theme.colorScheme.primary,
              fontSize: AppDimensions.fontSize20,
              fontWeight: FontWeight.w500,
            ),
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),

          // Account Type
          RegisterRoleView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

          // Fields
          const RegisterFieldsView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          // Submit view
          const Center(
            child: RegisterSubmitView(),
          ),
        ],
      ),
    );
  }
}
