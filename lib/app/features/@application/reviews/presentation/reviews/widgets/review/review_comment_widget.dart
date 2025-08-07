import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../providers/review index_provider.dart';
import '../../providers/reviews_controller_provider.dart';

class ReviewCommentWidget extends ConsumerWidget {
  const ReviewCommentWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      reviewsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      reviewIndexProvider,
    );

    final review = viewModels[index].data;
    final comment = review.comment ?? '';
    final commentIsNullOrEmpty = review.comment.isNullOrEmpty;

    if (commentIsNullOrEmpty) {
      return SizedBox.shrink();
    }

    return SizedBox(
      width: context.width,
      child: AppTextWidget(
        comment,
        textDirection: comment.textDirection,
      ).addMargin(
        top: AppDimensions.marginOrPadding10,
      ),
    );
  }
}
