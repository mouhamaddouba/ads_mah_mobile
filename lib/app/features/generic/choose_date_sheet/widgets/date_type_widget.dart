import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/choose_date_sheet_controller_provider.dart';
import '../providers/choose_date_sheet_index_provider.dart';
import '../providers/date_types_translation_provider.dart';

class DateTypeWidget extends ConsumerWidget {
  const DateTypeWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      chooseDateSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.read(
      chooseDateSheetIndexProvider,
    );

    final viewModel = viewModels[index];

    return AppTextWidget(
      ref.watch(
        dateTypesTranslationProvider(
          viewModel.data.key,
        ),
      ),
      isChip: true,
      withBackground: true,
      withBorder: true,
      borderColor: viewModel.isSelected ? context.theme.colorScheme.primary : context.theme.colorScheme.surface,
      onWidgetTap: () {
        final controller = ref.watch(
          chooseDateSheetControllerProvider.notifier,
        );
        controller.selectDateType(
          index: index,
        );
      },
    );
  }
}
