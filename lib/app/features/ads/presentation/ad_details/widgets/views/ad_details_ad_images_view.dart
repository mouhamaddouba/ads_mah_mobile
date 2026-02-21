import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_slider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_placeholder_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../domain/entities/ad_image.dart';
import '../../providers/ad_details_controller_provider.dart';
import 'ad_details_ad_images_favorite_view.dart';

class AdDetailsAdImagesView extends HookConsumerWidget {
  final bool isCurrentUser;

  const AdDetailsAdImagesView({
    super.key,
    required this.isCurrentUser,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoadingAdDetailsViewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.isLoadingAdDetailsViewModel,
      ),
    );

    final viewModel = ref.watch(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final images = viewModel.data.images ?? [];

    final imagesUrls = images
        .map(
          (
            AdImage image,
          ) =>
              image.uri ?? '',
        )
        .toList();

    final imageIndexState = useState<int>(
      0,
    );

    return Stack(
      children: [
        // Images
        AppSkeletonizerWidget(
          isLoading: isLoadingAdDetailsViewModel,
          replaceWidget: AppSkeletonizerPlaceholderWidget(
            width: double.infinity,
            height: AppDimensions.height300,
          ),
          child: SizedBox(
            height: AppDimensions.height300,
            child: AppImageSliderWidget(
              imagesUrls: imagesUrls,
              activeImageIndex: imageIndexState.value,
              disableImagePreview: false,
              // withDotsIndicator: true,
              // indicatorTop: 10,
              // indicatorStart: 10,
              // indicatorEnd: 10,
              onPageChanged: (
                int index,
              ) {
                imageIndexState.value = index;
              },
            ),
          ),
        ),

        // Favorite button and count
        if (!isCurrentUser)
          PositionedDirectional(
            top: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding16,
            child: AppSkeletonizerWidget(
              isLoading: isLoadingAdDetailsViewModel,
              isIgnore: true,
              child: const AdDetailsAdImagesFavoriteView(),
            ),
          ),

        // Image index chip
        PositionedDirectional(
          bottom: AppDimensions.marginOrPadding16,
          end: AppDimensions.marginOrPadding16,
          child: AppSkeletonizerWidget(
            isLoading: isLoadingAdDetailsViewModel,
            isIgnore: true,
            child: AppTextWidget(
              '${imageIndexState.value + 1}/${images.length}',
              textDirection: TextDirection.ltr,
              fontWeight: FontWeight.w800,
              textAlign: TextAlign.center,
              textColor: context.theme.colorScheme.onPrimary,
              withBackground: true,
              isChip: true,
              backgroundColor: context.theme.colorScheme.primary,
              prefix: AppIconWidget(
                iconData: MdiIcons.cameraOutline,
                size: AppDimensions.iconSize20,
                color: context.theme.colorScheme.onPrimary,
              ),
              isFlexible: true,
            ),
          ),
        ),

        // Back
        PositionedDirectional(
          top: AppDimensions.marginOrPadding16,
          start: AppDimensions.marginOrPadding16,
          child: const AppBackWidget(),
        ),
      ],
    );
  }
}
