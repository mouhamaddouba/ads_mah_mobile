import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/profile_content.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/providers/profile_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/views/profile_app_bar_view.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../auth/domain/entities/auth_user_data.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  void initState() {
    super.initState();

    final user = AuthUserData.defaultObject().copyWith(
      username: 'muhammadAzezy',
    );

    final controller = ref.read(
      profileControllerProvider.notifier,
    );
    controller.updateUser(
      user: user,
    );

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          profileControllerProvider.notifier,
        );

        // await controller.getAuthInfoProfile(
        //   onFailure: (
        //     String message,
        //     DialogTypeEnum dialogTypeEnum,
        //   ) async {
        //     await context.showAlertDialog(
        //       message: message,
        //       dialogTypeEnum: dialogTypeEnum,
        //       onOk: () {
        //         context.pop();
        //       },
        //     );
        //   },
        // );

        await controller.getAuthUserData(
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
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: const ProfileAppBarView(),
      content: const ProfileContent(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}