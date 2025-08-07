import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/choose_date_sheet_controller_provider.dart';
import 'choose_date_sheet_content.dart';
import 'widgets/view/choose_date_sheet_header_view.dart';

class ChooseDateSheetView extends ConsumerStatefulWidget {
  final String? dateType;
  final DateTime? startDate;
  final DateTime? endDate;

  const ChooseDateSheetView({
    super.key,
    required this.dateType,
    required this.startDate,
    required this.endDate,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChooseDateSheetViewState();
}

class _ChooseDateSheetViewState extends ConsumerState<ChooseDateSheetView> {
  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBottomSheetTemplateWidget(
      header: ChooseDateSheetHeaderView(),
      content: const ChooseDateSheetContent(),
    );
  }

  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          chooseDateSheetControllerProvider.notifier,
        );
        controller.afterViewReady(
          dateType: widget.dateType,
          startDate: widget.startDate,
          endDate: widget.endDate,
        );
      },
    );
  }
}
