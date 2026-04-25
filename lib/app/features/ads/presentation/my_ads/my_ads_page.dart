import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/ads_favorite_changes_tracking_provider.dart';
import 'my_ads_content.dart';
import 'providers/my_ads_controller_provider.dart';
import 'widgets/views/my_ads_app_bar_view.dart';

class MyAdsPage extends ConsumerStatefulWidget {
  const MyAdsPage({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MyAdsViewState();
}

class _MyAdsViewState extends ConsumerState<MyAdsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          myAdsControllerProvider.notifier,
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
    return
        // PopScope(
        // canPop: false,
        // onPopInvokedWithResult: (
        //   bool didPop,
        //   Object? result,
        // ) {
        //   if (!didPop) {
        //     final adsFavoriteChangesTracking = ref.read(
        //       adsFavoriteChangesTrackingProvider,
        //     );
        //     context.pop(
        //       adsFavoriteChangesTracking,
        //     );
        //   }
        // },
        // child:
        AppBasePage(
      appBar: const MyAdsAppBarView(),
      content: const MyAdsContent(),
      // withAppBarVerticalPadding: false,
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
    // );
  }
}