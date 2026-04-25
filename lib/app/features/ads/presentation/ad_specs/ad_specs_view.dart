import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../domain/entities/ad_spec.dart';
import 'ad_specs_content.dart';
import 'providers/ad_specs_controller_provider.dart';

class AdSpecsView extends ConsumerStatefulWidget {
  final List<AdSpec> specs;

  const AdSpecsView({
    super.key,
    required this.specs,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdSpecsViewState();
}

class _AdSpecsViewState extends ConsumerState<AdSpecsView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          adSpecsControllerProvider.notifier,
        );
        await controller.afterViewReady(
          specs: widget.specs,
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
    return AdSpecsContent();
  }
}