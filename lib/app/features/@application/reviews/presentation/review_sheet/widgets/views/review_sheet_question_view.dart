import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../core/constants/enums/reviews_type_enum.dart';
import '../../../../providers/reviews_type_translation_provider.dart';
import '../../providers/review_sheet_controller_provider.dart';

class ReviewSheetQuestionView extends ConsumerWidget {
  const ReviewSheetQuestionView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final type = ref.watch(
      reviewSheetControllerProvider.select(
        (value) => value.type,
      ),
    );

    final reviewsType = ReviewsTypeEnum.fromKey(
      key: type,
    );

    final question = ref.watch(
      reviewsTypeTranslationProvider(
        reviewsType.question,
      ),
    );

    final name = ref.watch(
      reviewSheetControllerProvider.select(
        (value) => value.name,
      ),
    );

    final nameIsnullOrEmpty = name.isNullOrEmpty;

    return Column(
      children: [
        AppTextWidget(
          question,
          fontSize: context.theme.textTheme.titleLarge?.fontSize,
          fontWeight: FontWeight.w700,
        ),

        // name
        if (!nameIsnullOrEmpty)
          AppTextWidget(
            name ?? '',
            fontSize: context.theme.textTheme.titleLarge?.fontSize,
            fontWeight: FontWeight.w700,
          ),
      ],
    );
  }
}
