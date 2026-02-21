import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/media/app_media_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_text_vertical_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/values/constants/app_assets.dart';

class FilePickerSheetContent extends ConsumerWidget {
  final bool withPhotoCamera;
  final bool withPhotoGallery;
  final bool withVideoCamera;
  final bool withVideoGallery;
  final bool withAudioFile;
  final bool withAudioRecorder;
  final bool withFile;

  final void Function(
    List<XFile> files,
  ) onFilesSelected;

  final bool withCropping;
  final double? maxWidth;
  final double? maxHeight;
  final int? quality;
  final int? maxFiles;

  const FilePickerSheetContent({
    super.key,
    this.withPhotoCamera = true,
    this.withPhotoGallery = true,
    this.withVideoCamera = false,
    this.withVideoGallery = false,
    this.withAudioFile = false,
    this.withAudioRecorder = false,
    this.withFile = false,
    required this.onFilesSelected,
    this.withCropping = true,
    this.maxWidth,
    this.maxHeight,
    this.quality,
    this.maxFiles,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return ListView(
      shrinkWrap: true,
      children: [
        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Options
        Wrap(
          spacing: AppDimensions.marginOrPadding20,
          runSpacing: AppDimensions.marginOrPadding20,
          direction: Axis.horizontal,
          alignment: WrapAlignment.center,
          children: [
            // Photo - Gallery
            if (withPhotoGallery)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.photoByGallery,
                text: context.localization.photo,
                onTap: () async {
                  final files = await AppMediaUtils.pickImagesFromGallery(
                    withCropping: withCropping,
                    maxWidth: maxWidth,
                    maxHeight: maxHeight,
                    quality: quality,
                  );

                  context.pop();

                  if (files.isNotEmpty) {
                    final selectedFiles = maxFiles != null ? files.take(maxFiles!).toList() : files;
                    onFilesSelected(
                      selectedFiles,
                    );
                  }
                },
              ),

            // Photo - Camera
            if (withPhotoCamera)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.photoByCamera,
                text: context.localization.camera,
                onTap: () async {
                  final files = await AppMediaUtils.pickImagesFromCamera(
                    withCropping: withCropping,
                    maxWidth: maxWidth,
                    maxHeight: maxHeight,
                    quality: quality,
                  );

                  context.pop();

                  if (files.isNotEmpty) {
                    final selectedFiles = maxFiles != null ? files.take(maxFiles!).toList() : files;
                    onFilesSelected(
                      selectedFiles,
                    );
                  }
                },
              ),

            // Video - Gallery
            if (withVideoGallery)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.videoByGallery,
                text: context.localization.video,
                onTap: () async {
                  final files = await AppMediaUtils.pickVideosFromGallery();

                  context.pop();

                  if (files.isNotEmpty) {
                    onFilesSelected(
                      files,
                    );
                  }
                },
              ),

            // Video - Camera
            if (withVideoCamera)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.videoByCamera,
                text: context.localization.camera,
                onTap: () async {
                  final files = await AppMediaUtils.pickVideosFromCamera();

                  context.pop();

                  if (files.isNotEmpty) {
                    onFilesSelected(
                      files,
                    );
                  }
                },
              ),

            // Audio - File
            if (withAudioFile)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.audioByFiles,
                text: context.localization.audio,
                onTap: () async {
                  final files = await AppMediaUtils.pickAudiosFromFiles();

                  context.pop();

                  if (files.isNotEmpty) {
                    onFilesSelected(
                      files,
                    );
                  }
                },
              ),

            // Audio - Recorder
            if (withAudioRecorder)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.audioByRecorder,
                text: context.localization.recorder,
                onTap: () async {
                  final files = await AppMediaUtils.pickAudiosFromRecorder();

                  context.pop();

                  if (files.isNotEmpty) {
                    onFilesSelected(
                      files,
                    );
                  }
                },
              ),

            // Files [Pdf, Doc, ....]
            if (withFile)
              AppIconTextVerticalButtonWidget(
                iconPath: AppAssets.file,
                text: context.localization.files,
                onTap: () async {
                  final files = await AppMediaUtils.pickDocsFromFiles();

                  context.pop();

                  if (files.isNotEmpty) {
                    onFilesSelected(
                      files,
                    );
                  }
                },
              ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),
      ],
    );
  }
}
