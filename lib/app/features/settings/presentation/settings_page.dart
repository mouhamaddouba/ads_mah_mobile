import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/settings/presentation/widgets/views/settings_app_bar_view.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/domain/entities/auth_user_data.dart';
import 'settings_content.dart';

class SettingsPage extends ConsumerStatefulWidget {
  const SettingsPage({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<SettingsPage> {
  @override
  void initState() {
    super.initState();

    ref
        .read(
          profileControllerProvider.notifier,
        )
        .updateUser(
          user: AuthUserData.defaultObject().copyWith(
            username: 'muhammadAzezy',
          ),
        );

    // AppFunctionUtils.delay(
    //   callback: () async {
    //     final controller = ref.read(
    //       profileControllerProvider.notifier,
    //     );
    //
    //     await controller.getAuthInfoProfile(
    //       onFailure: (
    //         String message,
    //         DialogTypeEnum dialogTypeEnum,
    //       ) async {
    //         await context.showAlertDialog(
    //           message: message,
    //           dialogTypeEnum: dialogTypeEnum,
    //           onOk: () {
    //             context.pop();
    //           },
    //         );
    //       },
    //     );
    //   },
    // );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: const SettingsAppBarView(),
      content: const SettingsContent(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}