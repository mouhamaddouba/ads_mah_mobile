import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';

import 'choose_color_sheet_content.dart';

class ChooseColorSheetView extends StatelessWidget {
  const ChooseColorSheetView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBottomSheetTemplateWidget(
      content: ChooseColorSheetContent(),
    );
  }
}
