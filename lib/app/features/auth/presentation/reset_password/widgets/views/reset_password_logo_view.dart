import 'package:ads_mah_mobile/app/global_widgets/app_logo_version_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ResetPasswordLogoView extends ConsumerWidget {
  const ResetPasswordLogoView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return const Center(
      child: AppLogoVersionWidget(),
    );
  }
}
