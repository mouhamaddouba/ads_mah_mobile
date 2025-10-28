import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/hooks/forgot_password_email_hook.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../providers/auth_phone_number_or_email_title_provider.dart';
import '../../../providers/forgot_password_controller_provider.dart';
import 'forgot_password_step_01_email_view.dart';
import 'forgot_password_step_01_navigation_view.dart';

class ForgotPasswordStep01View extends StatelessWidget {
  const ForgotPasswordStep01View({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: const [
        // Email
        ForgotPasswordStep01EmailView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Step navigation
        ForgotPasswordStep01NavigationView(),
      ],
    );
  }
}
