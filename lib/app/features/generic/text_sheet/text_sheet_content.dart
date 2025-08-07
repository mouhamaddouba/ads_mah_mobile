import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'widgets/view/text_sheet_note_field_view.dart';
import 'widgets/view/text_sheet_submit_view.dart';

class TextSheetContent extends ConsumerWidget {
  const TextSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Field
        TextSheetNoteFieldView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Submit
        TextSheetSubmitView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
