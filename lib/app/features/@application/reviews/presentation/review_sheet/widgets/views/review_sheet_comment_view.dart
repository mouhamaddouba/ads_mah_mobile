import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/review_sheet_comment_hook.dart';
import '../../providers/review_sheet_controller_provider.dart';

class ReviewSheetCommentView extends HookConsumerWidget {
  const ReviewSheetCommentView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final comment = ref
        .read(
          reviewSheetControllerProvider,
        )
        .comment;

    final textSheetTextEditingController = useReviewSheetComment(
      initialText: comment ?? '',
      ref: ref,
    );

    return AppTextFieldWidget(
      textController: textSheetTextEditingController,
      hintText: context.localization.shareYourOpinion,
      textAlign: TextAlign.start,
      text: comment ?? '',
      maxLines: 2,
      minLines: 2,
    );
  }
}
