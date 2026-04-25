import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'favorite_ads_content.dart';
import 'providers/favorite_ads_controller_provider.dart';
import 'widgets/views/favorite_ads_app_bar_view.dart';

class FavoriteAdsPage extends ConsumerStatefulWidget {
  const FavoriteAdsPage({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FavoriteAdsViewState();
}

class _FavoriteAdsViewState extends ConsumerState<FavoriteAdsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          favoriteAdsControllerProvider.notifier,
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
      appBar: const FavoriteAdsAppBarView(),
      content: const FavoriteAdsContent(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
    // );
  }
}