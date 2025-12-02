import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ads_filter_all_filter_options_view.dart';

class AdsFilterDrawerView extends HookConsumerWidget {
  const AdsFilterDrawerView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final emailEditStep = ref.watch(
    //   adsControllerProvider.select(
    //     (value) => value.emailEditStep,
    //   ),
    // );
    //
    // useEffect(
    //   () {
    //     AppFunctionUtils.delay(
    //       callback: () {
    //         final controller = ref.read(
    //           adsControllerProvider.notifier,
    //         );
    //         controller.updateEmailEditStep(
    //           emailEditStep: SettingsEmailStepEnum.values.first,
    //         );
    //       },
    //     );
    //     return;
    //   },
    //   [],
    // );

    return Drawer(
      elevation: 0,
      // width: null,
      backgroundColor: context.theme.colorScheme.surface,
      child: const AdsFilterAllFilterOptionsView(),
    );
  }
}