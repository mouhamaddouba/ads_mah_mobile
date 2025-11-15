import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ads_content.dart';
import 'providers/ads_category_id_parameter_provider.dart';
import 'providers/ads_controller_provider.dart';
import 'providers/ads_status_parameter_provider.dart';

class AdsView extends ConsumerStatefulWidget {
  const AdsView({
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PublishAdViewState();
}

class _PublishAdViewState extends ConsumerState<AdsView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final categoryIdParameter = ref.read(
          adsCategoryIdParameterProvider,
        );
        final statusParameter = ref.read(
          adsStatusParameterProvider,
        );

        final controller = ref.read(
          adsControllerProvider.notifier,
        );
        await controller.afterViewReady(
          categoryIdParameter: categoryIdParameter,
          statusParameter: statusParameter,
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
    return AdsContent();
  }
}