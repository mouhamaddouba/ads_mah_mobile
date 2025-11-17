import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_slider_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

class AdDetailsAdImagesView extends HookConsumerWidget {
  const AdDetailsAdImagesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    // final images = ref.read(
    //   adDetailsControllerProvider.select(
    //     (value) => value.ad.images,
    //   ),
    // );

    final images = [
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
      'https://tarboosh.cloud/storage/site/doPPUBgD1bGVe1cxxS73XmyBkOlH1bSpBm3vKtyB.webp',
    ];

    final imageIndexState = useState<int>(
      0,
    );

    return Stack(
      children: [
        // Images
        SizedBox(
          height: 300,
          child: AppImageSliderWidget(
            imagesUrls: images,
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

        // Favorite button
        PositionedDirectional(
          top: 16,
          end: 16,
          child: AppButtonWidget(
            text: '100',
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

        // Image index chip
        PositionedDirectional(
          bottom: 16,
          end: 16,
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
      ],
    );
  }
}