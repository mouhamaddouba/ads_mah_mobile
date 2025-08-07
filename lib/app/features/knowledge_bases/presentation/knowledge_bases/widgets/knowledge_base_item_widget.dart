import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_html_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_video_player_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/knowledge_base_index_provider.dart';
import '../providers/knowledge_bases_controller_provider.dart';

class KnowledgeBaseItemWidget extends ConsumerWidget {
  const KnowledgeBaseItemWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      knowledgeBasesControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      knowledgeBasesControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.watch(
      knowledgeBaseIndexProvider,
    );

    final viewModel = viewModels[index];

    return Material(
      elevation: AppDimensions.appElevation,
      borderRadius: const BorderRadiusDirectional.all(
        Radius.circular(
          AppDimensions.radius08,
        ),
      ),
      color: context.theme.colorScheme.surface,
      child: Padding(
        padding: const EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding10,
        ),
        child: AppSkeletonizerWidget(
          isLoading: isLoading,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and classify
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Expanded(
                    child: AppTextWidget(
                      viewModel.data.title,
                      textColor: context.theme.textTheme.titleMedium!.color,
                    ),
                  ),

                  // Space
                  const Gap(
                    AppDimensions.height10,
                  ),

                  // Classify
                  if (viewModel.data.knowledgeClassify.isNotEmpty)
                    AppTextWidget(
                      viewModel.data.knowledgeClassify,
                      fontSize: AppDimensions.fontSize14,
                      textColor: context.theme.colorScheme.primary,
                      maxLines: 1,
                      isChip: true,
                      withBackground: true,
                      backgroundColor: context.theme.colorScheme.primary.applyOpacity(),
                      backgroundHorizontalPadding: AppDimensions.marginOrPadding08,
                      backgroundVerticalPadding: AppDimensions.marginOrPadding04,
                      backgroundRadius: AppDimensions.radius05,
                    ),
                ],
              ),

              // Keywords
              if (viewModel.data.keywords.isNotEmpty)
                AppTextWidget(
                  viewModel.data.keywords.join(
                    ',',
                  ),
                  fontSize: AppDimensions.fontSize14,
                  textColor: context.theme.textTheme.labelMedium!.color,
                ),

              // Space
              if (viewModel.data.content.isNotEmpty)
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

              // Html
              if (viewModel.data.content.isNotEmpty)
                AppHtmlWidget(
                  html: viewModel.data.content,
                ),

              // Space
              if (viewModel.data.image != null)
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

              // Image
              if (viewModel.data.image != null)
                AppImageWidget(
                  width: context.width,
                  height: AppDimensions.height200,
                  fit: BoxFit.cover,
                  isRounded: true,
                  radius: AppDimensions.radius05,
                  disablePreview: false,
                  path: viewModel.data.image!.fullUrl.toResourcesUploadsUrl,
                ),

              // Space
              if (viewModel.data.video != null)
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

              // Video
              if (viewModel.data.video != null)
                AppVideoPlayerWidget(
                  path: viewModel.data.video!.fullUrl.toResourcesUploadsUrl,
                  height: AppDimensions.height200,
                  disablePreview: false,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
