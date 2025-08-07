import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';

class ReviewSheetHeaderView extends ConsumerWidget {
  const ReviewSheetHeaderView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      children: [
        // Back widget
        AppBackWidget(
          onTap: () async {
            context.pop();
          },
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        Expanded(
          child: AppTextWidget(
            context.localization.rateNow,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.titleLarge!.fontSize!,
            textColor: context.theme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
