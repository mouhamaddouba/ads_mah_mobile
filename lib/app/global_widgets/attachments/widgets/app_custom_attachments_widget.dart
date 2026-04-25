import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/list_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_assets_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/file_picker_sheet/file_picker_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/generic/image_editor/core/utils/app_image_editor_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AppCustomAttachmentsWidget extends HookConsumerWidget {
  final bool withPhotoCamera;
  final bool withPhotoGallery;
  final bool withPrimaryImage;
  final bool withImageOrder;
  final bool withEdit;
  final bool withRemove;

  final List<XFile>? initialImages;
  final void Function(
    List<XFile> images,
  )? onChanged;
  final int? maxImagesCount;

  const AppCustomAttachmentsWidget({
    super.key,
    this.withPhotoCamera = true,
    this.withPhotoGallery = true,
    this.withPrimaryImage = true,
    this.withImageOrder = true,
    this.withEdit = true,
    this.withRemove = true,
    this.initialImages,
    this.onChanged,
    this.maxImagesCount = AppDimensions.maxAdImagesCount,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final imagesState = useState<List<XFile>>(
      [
        ...initialImages ?? [],
      ],
    );

    useEffect(
      () {
        imagesState.value = [
          ...initialImages ?? [],
        ];
        return;
      },
      [
        initialImages,
      ],
    );

    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      padding: EdgeInsets.zero,
      cacheExtent: AppDimensions.width150,
      shrinkWrap: true,
      children: [
        ...List.generate(
          imagesState.value.length,
          (
            int index,
          ) {
            final image = imagesState.value[index];

            return Center(
              child: Stack(
                alignment: AlignmentDirectional.center,
                clipBehavior: Clip.none,
                children: [
                  // Image
                  AppImageWidget(
                    path: image.path,
                    fit: BoxFit.cover,
                    disablePreview: false,
                    width: AppDimensions.width150,
                    height: AppDimensions.height150,
                    isRounded: true,
                    border: Border.all(
                      width: AppDimensions.thickness02,
                      color: AppColors.gray01,
                    ),
                  ),

                  // Primary tag
                  if (withPrimaryImage)
                    if (index == 0)
                      PositionedDirectional(
                        top: AppDimensions.offset10,
                        // start: AppDimensions.offset10,
                        end: AppDimensions.offset10,
                        child: AppTextWidget(
                          textAlign: TextAlign.center,
                          context.localization.primaryImage,
                          isChip: true,
                          withBackground: true,
                          textColor: context.theme.colorScheme.onPrimary,
                          backgroundColor: context.theme.primaryColor,
                        ),
                      ),

                  // Image number
                  if (withImageOrder && (!withPrimaryImage || index != 0))
                    PositionedDirectional(
                      top: AppDimensions.offset10,
                      end: AppDimensions.offset10,
                      child: AppTextWidget(
                        textAlign: TextAlign.center,
                        '${context.localization.theImage} ${index + 1}',
                        isChip: true,
                        withBackground: true,
                        textColor: context.theme.colorScheme.onPrimary,
                        backgroundColor: context.theme.primaryColor,
                      ),
                    ),

                  // Set as primary
                  if (withPrimaryImage)
                    if (index != 0)
                      PositionedDirectional(
                        top: AppDimensions.offset10,
                        start: AppDimensions.offset10,
                        child: AppIconWidget(
                          iconData: Icons.home_outlined,
                          withBackground: true,
                          backgroundColor: context.theme.primaryColor,
                          color: context.theme.colorScheme.onPrimary,
                          enableBackgroundColor: true,
                          size: AppDimensions.iconSize20,
                          backgroundSize: AppDimensions.iconSize30,
                          onTap: () {
                            imagesState.value = [
                              image,
                              ...[
                                ...imagesState.value.removeItem(
                                  image,
                                )
                              ],
                            ];

                            onChanged?.call(
                              [
                                ...imagesState.value,
                              ],
                            );
                          },
                        ),
                      ),

                  // Remove
                  if (withRemove)
                    PositionedDirectional(
                      bottom: AppDimensions.offset10,
                      end: AppDimensions.offset10,
                      child: AppIconWidget(
                        iconData: Icons.clear,
                        withBackground: true,
                        backgroundColor: context.theme.primaryColor,
                        color: context.theme.colorScheme.onPrimary,
                        enableBackgroundColor: true,
                        size: AppDimensions.iconSize20,
                        backgroundSize: AppDimensions.iconSize30,
                        onTap: () {
                          final updatedImages = List<XFile>.from(
                            imagesState.value,
                          )..removeAt(
                              index,
                            );

                          imagesState.value = [
                            ...updatedImages,
                          ];

                          onChanged?.call(
                            [
                              ...imagesState.value,
                            ],
                          );
                        },
                      ),
                    ),

                  // Edit
                  if (withEdit)
                    PositionedDirectional(
                      bottom: AppDimensions.offset10,
                      start: AppDimensions.offset10,
                      child: AppIconWidget(
                        iconData: Icons.edit,
                        withBackground: true,
                        backgroundColor: context.theme.primaryColor,
                        color: context.theme.colorScheme.onPrimary,
                        enableBackgroundColor: true,
                        size: AppDimensions.iconSize20,
                        backgroundSize: AppDimensions.iconSize30,
                        onTap: () async {
                          final editedImage = await ImageEditorUtils.imageEditorWithNewPath(
                            file: imagesState.value[index],
                          );

                          final updated = List<XFile>.from(
                            imagesState.value,
                          )..[index] = editedImage;

                          imagesState.value = updated;

                          onChanged?.call(
                            [
                              ...imagesState.value,
                            ],
                          );
                        },
                      ),
                    ),
                ],
              ),
            );
          },
        ),

        // Add
        if (maxImagesCount == null || imagesState.value.length < maxImagesCount!)
          Center(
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
                width: AppDimensions.width150,
                height: AppDimensions.height150,
                borderRadius: AppDimensions.radius08,
                child: AppIconWidget(
                  iconData: Icons.add,
                  size: AppDimensions.iconSize50,
                  color: AppColors.gray02,
                ),
                onTap: () async {
                  await context.showAppModalBottomSheet(
                    isScrollControlled: false,
                    widget: FilePickerSheetView(
                      withPhotoCamera: withPhotoCamera,
                      withPhotoGallery: withPhotoGallery,
                      maxWidth: AppDimensions.adImageMaxWidth,
                      maxHeight: AppDimensions.adImageMaxHeight,
                      quality: AppDimensions.adImageQuality,
                      maxFiles: maxImagesCount != null ? maxImagesCount! - imagesState.value.length : null,
                      onFilesSelected: (
                        List<XFile> files,
                      ) async {
                        imagesState.value = [
                          ...imagesState.value,
                          ...files,
                        ];

                        onChanged?.call(
                          [
                            ...imagesState.value,
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
