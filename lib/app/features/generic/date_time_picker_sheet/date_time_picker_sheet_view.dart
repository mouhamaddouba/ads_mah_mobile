import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/generic/date_time_picker_sheet/widgets/views/date_time_picker_sheet_header_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'core/enum/date_time_enum.dart';
import 'date_time_picker_sheet_content.dart';
import 'providers/date_time_picker_sheet_controller_provider.dart';

class DateTimePickerSheetView extends ConsumerStatefulWidget {
  final DateTimeEnum pickMode;
  final DateTime? initialValue;
  final bool withDate;
  final bool withTime;

  const DateTimePickerSheetView({
    super.key,
    this.pickMode = DateTimeEnum.date,
    required this.initialValue,
    this.withDate = true,
    this.withTime = true,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DateTimePickerSheetViewState();
}

class _DateTimePickerSheetViewState extends ConsumerState<DateTimePickerSheetView> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          dateTimePickerSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          pickMode: widget.pickMode,
          initialValue: widget.initialValue,
          withDate: widget.withDate,
          withTime: widget.withTime,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBottomSheetTemplateWidget(
      header: DateTimePickerSheetHeaderView(),
      content: DateTimePickerSheetContent(),
    );
  }
}
