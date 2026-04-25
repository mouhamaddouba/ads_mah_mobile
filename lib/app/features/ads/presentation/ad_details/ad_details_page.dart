import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ad_details_content.dart';
import 'providers/ad_details_controller_provider.dart';
import 'widgets/views/ad_details_app_bar_view.dart';
import 'widgets/views/ad_details_bottom_bar_view.dart';

class AdDetailsPage extends ConsumerStatefulWidget {
  final int id;

  const AdDetailsPage({
    super.key,
    required this.id,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdDetailsViewState();
}

class _AdDetailsViewState extends ConsumerState<AdDetailsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          adDetailsControllerProvider.notifier,
        );
        await controller.afterViewReady(
          id: widget.id,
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
    final isFailedLoading = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isFailedLoading,
      ),
    );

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
      appBar: !isFailedLoading ? null : const AdDetailsAppBarView(),
      content: const AdDetailsContent(),
      bottomNavigationBar: isFailedLoading ? null : const AdDetailsBottomBarView(),
      withHorizontalPadding: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
    // );
  }
}
