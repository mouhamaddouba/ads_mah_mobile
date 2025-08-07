import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'contact_us_sheet_content.dart';
import 'providers/contact_us_sheet_controller_provider.dart';
import 'widgets/views/contact_us_sheet_header_view.dart';

class ContactUsSheetView extends ConsumerWidget {
  const ContactUsSheetView({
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
          contactUsSheetControllerProvider.notifier,
        );

        controller.prepareInitialData();
      },
    );

    return const AppBottomSheetTemplateWidget(
      content: ContactUsSheetContent(),
      header: ContactUsSheetHeaderView(),
    );
  }
}
