import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_slider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../domain/entities/ad_image.dart';
import '../../providers/ad_details_controller_provider.dart';

class AdDetailsAdImagesView extends HookConsumerWidget {
  const AdDetailsAdImagesView({
    super.key,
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

    final viewModel = ref.read(
      adDetailsControllerProvider.select(
        (value) => value.viewModel,
      ),
    );

    final images = viewModel.data.images!;
    final favoritesCount = viewModel.data.favoritesCount!;

    final imagesUrls = images
        .map(
          (
            AdImage image,
          ) =>
              image.uri!,
        )
        .toList();

    final imageIndexState = useState<int>(
      0,
    );

    return AppSkeletonizerWidget(
      isLoading: isLoadingAdDetailsViewModel,
      child: Stack(
        children: [
          // Images
          SizedBox(
            height: AppDimensions.height300,
            child: AppSkeletonizerWidget(
              isLoading: isLoadingAdDetailsViewModel,
              isIgnoreWidget: true,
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
          PositionedDirectional(
            top: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding16,
            child: AppSkeletonizerWidget(
              isLoading: isLoadingAdDetailsViewModel,
              isIgnoreWidget: true,
              child: AppButtonWidget(
                text: '$favoritesCount',
                isGradient: false,
                afterTextIcon: AppIconWidget(
                  iconData: Icons.favorite_outline,
                ),
                padding: EdgeInsetsDirectional.all(
                  AppDimensions.marginOrPadding10,
                ),
                textColor: context.theme.colorScheme.onSurface,
                color: context.theme.colorScheme.surface,
                onPressed: () {},
              ),
            ),
          ),

          // Image index chip
          PositionedDirectional(
            bottom: AppDimensions.marginOrPadding16,
            end: AppDimensions.marginOrPadding16,
            child: AppSkeletonizerWidget(
              isLoading: isLoadingAdDetailsViewModel,
              isIgnoreWidget: true,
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
                  iconData: MdiIcons.camera,
                  size: AppDimensions.iconSize20,
                  color: context.theme.colorScheme.onPrimary,
                ),
                isFlexible: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}