import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ads_search_content.dart';
import 'providers/ads_search_controller_provider.dart';
import 'widgets/views/ads_search_app_bar_view.dart';

/// Search tab (also its own route): pinned title and search pill, then the toolbar, active
/// filter chips and results. The filter opens as a sheet (see ads_search_filter_sheet.dart).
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
  /// The header gets a hairline and a soft veil once the results scroll under it
  bool _scrolled = false;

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
            await context.showAlertDialog<void>(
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
    ref.watch(
      adsSearchControllerProvider.select(
        (value) => value.adsFilterData,
      ),
    );

    final scheme = context.theme.colorScheme;

    return AppBasePage(
      content: Column(
        children: [
          AnimatedContainer(
            duration: AppMotion.medium,
            curve: AppMotion.standard,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
            decoration: BoxDecoration(
              color: context.theme.scaffoldBackgroundColor,
              border: Border(
                bottom: BorderSide(color: scheme.onSurface.withValues(alpha: _scrolled ? 0.07 : 0)),
              ),
            ),
            child: const AdsSearchAppBarView(),
          ),
          Expanded(
            child: NotificationListener<ScrollUpdateNotification>(
              onNotification: (notification) {
                if (notification.depth == 0) {
                  final scrolled = notification.metrics.pixels > 4;
                  if (scrolled != _scrolled) setState(() => _scrolled = scrolled);
                }
                return false;
              },
              child: const AdsSearchContent(),
            ),
          ),
        ],
      ),
      withHorizontalPadding: false,
      withForcedSafeArea: false,
      overlapSystemBars: false,
      backgroundColor: context.theme.scaffoldBackgroundColor,
      statusBarColor: context.theme.scaffoldBackgroundColor,
    );
  }
}
