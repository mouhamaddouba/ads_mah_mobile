import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/publish_ad_controller_provider.dart';
import 'publish_ad_content.dart';
import 'widgets/views/publish_ad_app_bar_view.dart';

class PublishAdPage extends ConsumerStatefulWidget {
  const PublishAdPage({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PublishAdPageState();
}

class _PublishAdPageState extends ConsumerState<PublishAdPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          publishAdControllerProvider.notifier,
        );
        await controller.afterViewReady(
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
          onSuccess: (
            String message,
          ) async {},
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      appBar: const PublishAdAppBarView(),
      content: const PublishAdContent(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}