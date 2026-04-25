import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ads_search_content.dart';
import 'providers/ads_search_controller_provider.dart';
import 'widgets/views/ads_search_ads_filter_view.dart';
import 'widgets/views/ads_search_app_bar_view.dart';

class AdsSearchPage extends ConsumerStatefulWidget {
  final int? categoryId;
  final int? selectableCategorySpecId;
  final int? selectableCategorySpecSelectedValueId;
  final String? initialSearchText;

  const AdsSearchPage({
    super.key,
    this.categoryId,
    this.selectableCategorySpecId,
    this.selectableCategorySpecSelectedValueId,
    this.initialSearchText,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdsSearchViewState();
}

class _AdsSearchViewState extends ConsumerState<AdsSearchPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        // TODO: Passing controller review later (Reconsider design)
        final adsController = ref.read(
          adsControllerProvider.notifier,
        );

        final controller = ref.read(
          adsSearchControllerProvider.notifier,
        );
        await controller.afterViewReady(
          categoryId: widget.categoryId,
          selectableCategorySpecId: widget.selectableCategorySpecId,
          selectableCategorySpecSelectedValueId: widget.selectableCategorySpecSelectedValueId,
          initialSearchText: widget.initialSearchText,
          adsController: adsController,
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
    // TODO: Take a look at this (won't update without it)
    final adsFilterData = ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData,
      ),
    );

    return AppBasePage(
      appBar: const AdsSearchAppBarView(),
      endDrawer: Drawer(
        elevation: 0,
        backgroundColor: context.theme.colorScheme.surface,
        child: const AdsSearchAdsFilterView(),
      ),
      content: const AdsSearchContent(),
      withHorizontalPadding: false,
      withForcedSafeArea: false,
      overlapSystemBars: false,
      backgroundColor: context.backgroundForSplashAndAuthPages,
      statusBarColor: context.backgroundForSplashAndAuthPages,
    );
  }
}