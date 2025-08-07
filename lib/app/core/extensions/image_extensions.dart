import 'dart:math';

import 'package:image/image.dart';

extension ImageExtensions on Image {
  Image centerCrop(double aspectRatio) {
    final rect = _getCropRect(
      sourceWidth: width,
      sourceHeight: height,
      aspectRatio: aspectRatio,
    );

    return copyCrop(
      this,
      x: rect.left,
      y: rect.top,
      width: rect.width,
      height: rect.height,
    );
  }

  Image cropAndResize(double aspectRatio, int width) {
    final cropped = centerCrop(aspectRatio);
    final croppedResized = copyResize(
      cropped,
      width: width,
      interpolation: Interpolation.average,
    );
    if (cropped.width <= width) {
      // do not resize if cropped image is smaller
      // than desired image size
      // to avoid upscaling
      return cropped;
    }
    return croppedResized;
  }

  Rectangle<int> _getCropRect({
    required int sourceWidth,
    required int sourceHeight,
    required double aspectRatio,
  }) {
    var left = 0;
    var top = 0;
    var width = sourceWidth;
    var height = sourceHeight;

    if (aspectRatio < sourceWidth / sourceHeight) {
      // crop horizontally, from width
      width = (sourceHeight * aspectRatio).toInt(); // set new cropped width
      left = (sourceWidth - width) ~/ 2;
    } else if (aspectRatio > sourceWidth / sourceHeight) {
      // crop vertically, from height
      height = sourceWidth ~/ aspectRatio; // set new cropped height
      top = (sourceHeight - height) ~/ 2;
    }
    // else source and destination have same aspect ratio

    return Rectangle<int>(left, top, width, height);
  }
}
