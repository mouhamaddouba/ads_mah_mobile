import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';

class ImageCropperUiState {
  final bool isLoading;
  final Uint8List croppedImageBytes;
  final CropController cropController;

  const ImageCropperUiState({
    required this.isLoading,
    required this.croppedImageBytes,
    required this.cropController,
  });

  ImageCropperUiState.defaultObj()
      : this(
          isLoading: true,
          croppedImageBytes: Uint8List(
            0,
          ),
          cropController: CropController(),
        );

  ImageCropperUiState copyWith({
    bool? isLoading,
    Uint8List? croppedImageBytes,
    CropController? cropController,
  }) =>
      ImageCropperUiState(
        isLoading: isLoading ?? this.isLoading,
        croppedImageBytes: croppedImageBytes ?? this.croppedImageBytes,
        cropController: cropController ?? this.cropController,
      );
}