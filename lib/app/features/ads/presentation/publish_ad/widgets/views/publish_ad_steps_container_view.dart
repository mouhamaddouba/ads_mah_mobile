import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/values/enums/publish_ad/publish_ad_step_enum.dart';
import 'step_01/publish_ad_step_01_view.dart';
import 'step_02/publish_ad_step_02_view.dart';
import 'step_03/publish_ad_step_03_view.dart';
import 'step_04/publish_ad_step_04_view.dart';
import 'step_05/publish_ad_step_05_view.dart';
import 'step_06/publish_ad_step_06_view.dart';

class PublishAdStepsContainerView extends HookConsumerWidget {
  const PublishAdStepsContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    useEffect(
      () {
        AppFunctionUtils.delay(
          callback: () {
            final controller = ref.read(
              publishAdControllerProvider.notifier,
            );
            controller.goToStep(
              order: PublishAdStepEnum.step01.order,
            );
          },
        );
        return;
      },
      [],
    );

    final publishAdStep = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.step,
      ),
    );

    return switch (publishAdStep) {
      PublishAdStepEnum.step01 => const PublishAdStep01View(),
      PublishAdStepEnum.step02 => const PublishAdStep02View(),
      PublishAdStepEnum.step03 => const PublishAdStep03View(),
      PublishAdStepEnum.step04 => const PublishAdStep04View(),
      PublishAdStepEnum.step05 => const PublishAdStep05View(),
      PublishAdStepEnum.step06 => const PublishAdStep06View(),
    };
  }
}
