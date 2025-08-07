import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/description_image_sheet_controller_provider.dart';

class DescriptionImageSheetContent extends ConsumerWidget {
  const DescriptionImageSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final title = ref.watch(
      descriptionImageSheetControllerProvider.select(
        (value) => value.title,
      ),
    );

    final brief = ref.watch(
      descriptionImageSheetControllerProvider.select(
        (value) => value.brief,
      ),
    );

    final full = ref.watch(
      descriptionImageSheetControllerProvider.select(
        (value) => value.full,
      ),
    );

    final imagePath = ref.watch(
      descriptionImageSheetControllerProvider.select(
        (value) => value.imagePath,
      ),
    );

    return ListView(
      shrinkWrap: true,
      children: [
        // Title
        if (title != null)
          AppTextWidget(
            title,
            fontSize: AppDimensions.fontSize18,
            textColor: context.theme.textTheme.titleMedium!.color,
          ),

        // Space
        if (title != null && (brief != null || full != null || imagePath != null))
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Brief
        if (brief != null)
          AppTextWidget(
            brief,
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleMedium!.color,
          ),

        // Space
        if (brief != null && (full != null || imagePath != null))
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Full
        if (full != null)
          AppTextWidget(
            full,
            fontSize: AppDimensions.fontSize16,
            textColor: context.theme.textTheme.titleMedium!.color,
          ),

        // Space
        if (full != null && imagePath != null)
          const Gap(
            AppDimensions.marginOrPadding10,
          ),

        // Image
        if (imagePath != null)
          AppImageWidget(
            width: context.width,
            isRounded: true,
            radius: AppDimensions.radius08,
            disablePreview: false,
            path: imagePath,
          ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
