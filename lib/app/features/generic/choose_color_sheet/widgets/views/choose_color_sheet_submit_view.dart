import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/providers/choose_color_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ChooseColorSheetSubmitView extends ConsumerWidget {
  const ChooseColorSheetSubmitView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final selectedValue = ref.watch(
      chooseColorSheetControllerProvider.select(
        (value) => value.selectedValue,
      ),
    );

    return AppButtonWidget(
      text: context.localization.ok,
      isGradient: true,
      onPressed: () {
        context.pop<Map<String, Color?>>(
          {
            AppRouterKeys.selectedColor: selectedValue,
          },
        );
      },
      gradient: LinearGradient(
        colors: [
          context.theme.colorScheme.primary,
          AppColors.black01,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    );
  }
}
