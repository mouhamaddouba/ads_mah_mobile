import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_primary_button_widget.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/routing/login_routing.dart';
import 'package:flutter/cupertino.dart';

class LoginBrowseAsGuestView extends StatelessWidget {
  const LoginBrowseAsGuestView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AuthPrimaryButtonWidget(
      label: context.localization.browseAsGuest,
      onPressed: () {
        context.loginToDashboard();
      },
      tonal: true,
    );
  }
}
