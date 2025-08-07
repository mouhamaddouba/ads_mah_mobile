import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/text_sheet_controller_provider.dart';

class TextSheetSubmitView extends ConsumerWidget {
  const TextSheetSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final text = ref.watch(
      textSheetControllerProvider.select(
        (value) => value.text,
      ),
    );

    return AppButtonWidget(
      text: context.localization.ok,
      isGradient: false,
      textColor: context.theme.colorScheme.secondary,
      onPressed: () async {
        context.pop(
          {
            AppRouterKeys.text: text,
          },
        );
      },
    );
  }
}
