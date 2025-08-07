import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';

import '../../providers/reviews_controller_provider.dart';

class ReviewsAppBarView extends ConsumerWidget {
  const ReviewsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      reviewsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final title = ref
        .read(
          reviewsControllerProvider,
        )
        .title;

    return AppSkeletonizerWidget(
      isLoading: isLoading,
      child: Row(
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
              title,
              textAlign: TextAlign.start,
              fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
              textColor: context.theme.textTheme.headlineSmall!.color,
              fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            ),
          ),
        ],
      ),
    );
  }
}
