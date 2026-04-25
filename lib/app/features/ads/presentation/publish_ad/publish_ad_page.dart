import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/values/enums/publish_ad/publish_ad_mode_enum.dart';
import '../../domain/entities/ad.dart';
import 'providers/publish_ad_controller_provider.dart';
import 'publish_ad_content.dart';
import 'widgets/views/publish_ad_app_bar_view.dart';

class PublishAdPage extends ConsumerStatefulWidget {
  final PublishAdModeEnum? mode;
  final Ad? ad;

  const PublishAdPage({
    super.key,
    this.mode = PublishAdModeEnum.create,
    this.ad,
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
          mode: widget.mode,
          ad: widget.ad,
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (
        bool didPop,
        Object? result,
      ) async {
        if (!didPop) {
          final controller = ref.read(
            publishAdControllerProvider.notifier,
          );
          await controller.saveAsDraftPop(
            context: context,
          );
        }
      },
      child: AppBasePage(
        appBar: const PublishAdAppBarView(),
        content: const PublishAdContent(),
        withHorizontalPadding: false,
        backgroundColor: context.backgroundForSplashAndAuthPages,
        statusBarColor: context.backgroundForSplashAndAuthPages,
      ),
    );
  }
}