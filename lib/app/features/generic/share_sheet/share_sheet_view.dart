import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/generic/share_sheet/providers/share_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'share_sheet_content.dart';
import 'widgets/views/share_sheet_header_view.dart';

class ShareSheetView extends ConsumerWidget {
  const ShareSheetView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          shareSheetControllerProvider.notifier,
        );

        controller.prepareInitialData();
      },
    );

    return const AppBottomSheetTemplateWidget(
      header: ShareSheetHeaderView(),
      content: ShareSheetContent(),
    );
  }
}
