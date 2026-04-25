import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/domain/entities/ads_filter_data.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ads_filter_content.dart';
import 'providers/ads_filter_controller_provider.dart';

class AdsFilterView extends ConsumerStatefulWidget {
  final AdsFilterData adsFilterData;

  const AdsFilterView({
    super.key,
    required this.adsFilterData,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdsFilterViewState();
}

class _AdsFilterViewState extends ConsumerState<AdsFilterView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          adsFilterControllerProvider.notifier,
        );
        await controller.afterViewReady(
          data: widget.adsFilterData,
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
    return const AdsFilterContent();
  }
}