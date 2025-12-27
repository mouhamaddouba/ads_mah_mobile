import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/splash_controller_provider.dart';
import 'splash_content.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({
    super.key,
  });

  @override
  ConsumerState createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          splashControllerProvider.notifier,
        );
        await controller.initialize(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) {
            context.showAlertDialog(
                message: message,
                dialogTypeEnum: dialogTypeEnum,
                onOk: () {
                  context.pop();
                });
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
      content: const SplashContent(),
      backgroundColor: context.theme.colorScheme.onPrimary,
      statusBarColor: context.theme.colorScheme.onPrimary,
      overlapSystemBars: true,
      // backgroundColor: context.backgroundForSplashAndAuthPages,
      // statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}