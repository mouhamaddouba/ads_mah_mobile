import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/text_sheet_controller_provider.dart';

class TextSheetHeaderView extends ConsumerWidget {
  const TextSheetHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final title = ref.watch(
      textSheetControllerProvider.select(
        (value) => value.title,
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Expanded(
          child: AppTextWidget(
            title,
            fontSize: context.theme.textTheme.titleMedium!.fontSize,
            textColor: context.theme.textTheme.titleMedium!.color,
          ),
        ),
      ],
    );
  }
}
