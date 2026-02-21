import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/attachments/widgets/app_custom_attachments_widget.dart';
import 'package:dotted_border/dotted_border.dart' show DottedBorder, RoundedRectDottedBorderOptions;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../domain/entities/ad_image.dart';
import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep03ImagesInputView extends ConsumerWidget {
  const PublishAdStep03ImagesInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final appAssets = ref.read(
      appAssetsProvider,
    );

    final images = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.images,
      ),
    );

    if (images.isNullOrEmpty) {
      return Center(
        child: DottedBorder(
          options: const RoundedRectDottedBorderOptions(
            padding: EdgeInsets.zero,
            radius: Radius.circular(
              AppDimensions.radius08,
            ),
            color: AppColors.gray02,
            dashPattern: [
              10,
              5,
            ],
          ),
          child: AppContainerWidget(
            width: double.infinity,
            height: AppDimensions.height150,
            borderRadius: AppDimensions.radius08,
            child: Column(
              children: [
                // Image
                AppImageWidget(
                  path: appAssets.addImage,
                  width: AppDimensions.width100,
                  height: AppDimensions.height100,
                ),

                // Space
                const Gap(
                  AppDimensions.marginOrPadding10,
                ),

                // Tip
                AppTextWidget(
                  context.localization.chooseFile,
                ),
              ],
            ),
            onTap: () async {
              await context.showAppModalBottomSheet(
                isScrollControlled: false,
                widget: FilePickerSheetView(
                  withPhotoCamera: true,
                  withPhotoGallery: true,
                  maxWidth: AppDimensions.adImageMaxWidth,
                  maxHeight: AppDimensions.adImageMaxHeight,
                  quality: AppDimensions.adImageQuality,
                  maxFiles: AppDimensions.maxAdImagesCount,
                  onFilesSelected: (
                    List<XFile> files,
                  ) async {
                    final controller = ref.read(
                      publishAdControllerProvider.notifier,
                    );
                    final ad = ref.read(
                      publishAdControllerProvider.select(
                        (value) => value.ad,
                      ),
                    );
                    controller.updateAd(
                      ad: ad.copyWith(
                        images: files
                            .map(
                              (
                                XFile file,
                              ) =>
                                  AdImage(
                                file: file,
                              ),
                            )
                            .toList(),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ).addMargin(
          top: AppDimensions.marginOrPadding16,
          bottom: AppDimensions.marginOrPadding16,
        ),
      );
    }

    return AppCustomAttachmentsWidget(
      initialImages: images
          ?.map(
            (
              AdImage image,
            ) {
              return image.file;
            },
          )
          .whereType<XFile>()
          .toList(),
      onChanged: (
        List<XFile> images,
      ) {
        final controller = ref.read(
          publishAdControllerProvider.notifier,
        );
        final ad = ref.read(
          publishAdControllerProvider.select(
            (value) => value.ad,
          ),
        );
        controller.updateAd(
          ad: ad.copyWith(
            images: images
                .map(
                  (
                    XFile file,
                  ) =>
                      AdImage(
                    file: file,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}
