import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/enums/ad_details/ad_details_complaint_step_enum.dart';
import '../../../providers/ad_details_controller_provider.dart';
import 'steps/step_01/ad_details_complaint_step_01_view.dart';
import 'steps/step_02/ad_details_complaint_step_02_view.dart';
import 'steps/step_03/ad_details_complaint_step_03_view.dart';

class AdDetailsComplaintStepsContainerView extends HookConsumerWidget {
  const AdDetailsComplaintStepsContainerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final complaintStep = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.complaintStep,
      ),
    );

    useEffect(
      () {
        AppFunctionUtils.delay(
          callback: () {
            final controller = ref.read(
              adDetailsControllerProvider.notifier,
            );
            controller.goToStep(
              order: AdDetailsComplaintStepEnum.values.first.order,
            );
          },
        );
        return;
      },
      [],
    );

    return switch (complaintStep) {
      AdDetailsComplaintStepEnum.step01 => const AdDetailsComplaintStep01View(),
      AdDetailsComplaintStepEnum.step02 => const AdDetailsComplaintStep02View(),
      AdDetailsComplaintStepEnum.step03 => const AdDetailsComplaintStep03View(),
    };
  }
}