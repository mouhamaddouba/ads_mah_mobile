import 'dart:io';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";

import 'package:ads_mah_mobile/app/core/extensions/ref_extensions.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:crop_your_image/crop_your_image.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/image_cropper_ui_state.dart';

class ImageCropperController extends AutoDisposeNotifier<ImageCropperUiState> {
  @override
  ImageCropperUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
      () {
        _onResume();
      },
    );

    ref.onCancel(
      () {
        _onCancel();
      },
    );

    ref.onDispose(
      () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  ImageCropperUiState _onInit() => ImageCropperUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required File file,
  }) {
    state = state.copyWith(
      croppedImageBytes: file.readAsBytesSync(),
      isLoading: false,
    );
  }

  void crop() {
    state = state.copyWith(
      isLoading: true,
    );

    final cropController = state.cropController;
    cropController.crop();
  }

  void onCropped({
    required CropResult result,
  }) {
    if (result is CropSuccess) {
      ref.router.pop(
        {
          AppRouterKeys.imageBytes: result.croppedImage,
        },
      );
    }

    state = state.copyWith(
      isLoading: false,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}