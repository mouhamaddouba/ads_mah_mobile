import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/int_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/features/auth/core/values/enums/auth_one_time_password_purpose_enum.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/verification/verification_view.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_pin_code_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:pinput/pinput.dart';

import '../../../../../core/values/constants/auth_constants.dart';
import '../../../hooks/forgot_password_pin_code_hook.dart';
import '../../../providers/forgot_password_controller_provider.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

import 'forgot_password_step_02_verification_view.dart';

class ForgotPasswordStep02View extends StatelessWidget {
  const ForgotPasswordStep02View({
    super.key,
  });

  @override
  Widget build(BuildContext context,) {
    return ForgotPasswordStep02VerificationView();
  }
}