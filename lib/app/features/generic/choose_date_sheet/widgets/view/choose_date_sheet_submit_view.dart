import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/choose_date_sheet_controller_provider.dart';

class ChooseDateSheetSubmitView extends ConsumerWidget {
  const ChooseDateSheetSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppButtonWidget(
      text: context.localization.ok,
      isGradient: false,
      textColor: context.theme.colorScheme.secondary,
      onPressed: () async {
        final state = ref.read(
          chooseDateSheetControllerProvider,
        );
        context.pop(
          {
            AppRouterKeys.dateType: state.dateType,
            AppRouterKeys.startDate: state.startDate,
            AppRouterKeys.endDate: state.endDate,
          },
        );
      },
    );
  }
}
