import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_date_time_pick_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../core/enum/date_types_enum.dart';
import '../../providers/choose_date_sheet_controller_provider.dart';

class ChooseDateSheetStartDateView extends ConsumerWidget {
  const ChooseDateSheetStartDateView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final startDate = ref.watch(
      chooseDateSheetControllerProvider.select(
        (value) => value.startDate,
      ),
    );

    return AppLabelValueWidget(
      label: context.localization.from,
      valueWidget: AppDateTimePickWidget(
        dateTime: startDate,
        withDate: true,
        withTime: false,
        onChange: (
          DateTime? dateTime,
        ) {
          final controller = ref.read(
            chooseDateSheetControllerProvider.notifier,
          );
          controller.updateStartDate(
            value: dateTime,
          );
        },
      ),
    );
  }
}
