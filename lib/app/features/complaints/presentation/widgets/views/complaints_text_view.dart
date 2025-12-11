import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'complaints_text_input_view.dart';
import 'complaints_text_navigation_view.dart';

class ComplaintsTextView extends HookConsumerWidget {
  const ComplaintsTextView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Column(
      children: [
        // Title
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AppTextWidget(
            context.localization.lastStep,
            fontWeight: FontWeight.w800,
            fontSize: AppDimensions.fontSize20,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Input
        const ComplaintsTextInputView(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding24,
        ),

        // Navigation
        const ComplaintsTextNavigationView(),
      ],
    );
  }
}