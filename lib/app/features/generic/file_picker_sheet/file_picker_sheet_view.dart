import 'package:ads_mah_mobile/app/global_widgets/app_bottom_sheet_template_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'file_picker_sheet_content.dart';

class FilePickerSheetView extends ConsumerWidget {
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

  const FilePickerSheetView({
    super.key,
    required this.onFilesSelected,
    this.withPhotoCamera = true,
    this.withPhotoGallery = true,
    this.withVideoCamera = false,
    this.withVideoGallery = false,
    this.withAudioFile = false,
    this.withAudioRecorder = false,
    this.withFile = false,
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
    return AppBottomSheetTemplateWidget(
      content: FilePickerSheetContent(
        withPhotoCamera: withPhotoCamera,
        withPhotoGallery: withPhotoGallery,
        withVideoCamera: withVideoCamera,
        withVideoGallery: withVideoGallery,
        withAudioFile: withAudioFile,
        withAudioRecorder: withAudioRecorder,
        withFile: withFile,
        onFilesSelected: onFilesSelected,
        withCropping: withCropping,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        quality: quality,
        maxFiles: maxFiles,
      ),
    );
  }
}
