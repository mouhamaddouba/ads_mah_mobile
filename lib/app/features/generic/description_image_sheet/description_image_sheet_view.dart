import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'description_image_sheet_content.dart';
import 'providers/description_image_sheet_controller_provider.dart';

class DescriptionImageSheetView extends ConsumerWidget {
  final String? title;
  final String? brief;
  final String? full;
  final String? imagePath;

  const DescriptionImageSheetView({
    super.key,
    required this.title,
    required this.brief,
    required this.full,
    required this.imagePath,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          descriptionImageSheetControllerProvider.notifier,
        );

        controller.afterViewReady(
          title: title,
          brief: brief,
          full: full,
          imagePath: imagePath,
        );
      },
    );

    return const AppBottomSheetTemplateWidget(
      content: DescriptionImageSheetContent(),
    );
  }
}
