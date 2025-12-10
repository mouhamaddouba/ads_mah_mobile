import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:flutter/cupertino.dart';

class LoginBrowseAsGuestView extends StatelessWidget {
  const LoginBrowseAsGuestView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppButtonWidget(
      text: context.localization.browseAsGuest,
      isBordered: true,
      borderColor: context.theme.colorScheme.onSurface,
      textColor: context.theme.colorScheme.onSurface,
      color: AppColors.transparent,
      isGradient: false,
      // isBordered: true,
      onPressed: () {
        context.loginToDashboard();
      },
    );
  }
}