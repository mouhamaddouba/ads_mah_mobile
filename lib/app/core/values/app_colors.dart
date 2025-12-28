import 'package:flutter/material.dart';

abstract class AppColors {
  static const black00 = Color(0xFF000000);
  static const black01 = Color(0xFF1E1E1E);
  static const black02 = Color(0xFF3A4750);
  static const black03 = Color(0xFF35434D);
  static const black04 = Color(0xFF4A5660);
  static const black87 = Color(0xDD000000);
  static const black54 = Color(0x8A000000);

  static const white01 = Color(0xFFFFFFFF);
  static const white02 = Color(0xb3d9d9d9);
  static const white03 = Color(0x89d9d9d9);
  static const white04 = Color(0xFFd9d9d9);
  static const white05 = Color(0xFFF1F1F1);
  static const white06 = Color(0xFFF5F3EB);

  static const gray00 = Color(0xFF474342);
  static const gray01 = Color(0xFFB3B3B3);
  static const gray02 = Color(0xFFA19A9A);
  static const gray03 = Color(0x80C0C0C0);
  static const gray04 = Color(0xFFF5F5F5);
  static const gray05 = Color(0xFFC0C0C0);
  static const gray06 = Color(0xFFB6B6B6);
  static const gray07 = Color(0xFFF0F0F0);
  static const gray08 = Color(0x1A474342);
  static const gray09 = Color(0xFF7A7A7A);
  static const gray10 = Color(0xFF6C757D);
  static const gray11 = Color(0xFFF8F9FA);
  static const gray12 = Color(0xFF595C5F);

  static const yellow01 = Color(0xFFE8C54C);
  static const yellow02 = Color(0xFFE2E457);
  static const yellow03 = Color(0xFFFFC107);

  static const red01 = Color(0xFFEA6666);
  static const red02 = Color(0xFFF61A1A);
  static const red03 = Color(0xFFF44336);
  static const red04 = Color(0xFFBE0505);

  static const green01 = Color(0xFF025908);
  static const green02 = Color(0xA3025908);
  static const green03 = Color(0xFF5ECB83);
  static const green04 = Color(0xFF67E291);
  static const green05 = Color(0xFF4CAF50);
  static const green06 = Color(0xFF8BC34A);
  static const green07 = Color(0xFF0B9A06);
  static const green08 = Color(0xFFB1FD58);

  static const blue01 = Color(0xFF5391E9);
  static const blue02 = Color(0xFFDFEDFF);
  static const blue03 = Color(0xFFE2F7FC);
  static const blue04 = Color(0xFFD7EDF8);

  static const orange01 = Color(0xFFFFD537);
  static const orange02 = Color(0xffe7831c);
  static const orange03 = Color(0xFFE57C27);

  static const gold = Color(0xFFD3B358);
  static const transparent = Color(0x00ffffff);
  static const indicator = Color(0x223e6c4c);

  static const required = red01;

  static const labelTextLight = gray01;
  static const subtitleTextLight = gray01;

  static const labelTextDark = gray02;
  static const subtitleTextDark = gray02;
  static const textDark = gray01;

  static const iconLight = gray01;
  static const iconBackgroundLight = Color(0xFFD9D9D9);
  static const onLight200 = Color(0xFF5B5B5B);
  static const onLight300 = Color(0xFF939393);
  static const errorLight = red04;
  static const successLight = Color(0xFF138A27);
  static const warningLight = Color(0xFFEA972B);

  static const label = black02;
  static const disabled = gray06;

  static const baseShimmerLight = Color(0xFFE0E0E0);
  static const highlightShimmerLight = Color(0xFFF5F5F5);
  static const baseShimmerDark = Color(0xFF333333);
  static const highlightShimmerDark = Color(0xFF555555);

  static const fillingSecondary = Color(0xFFF6F6F6);

  ///region Gradients

  static const linearGradientBlackTop = LinearGradient(
    colors: [
      Colors.black38,
      Colors.transparent,
    ],
    begin: AlignmentDirectional.topCenter,
    end: AlignmentDirectional.bottomCenter,
  );

  static const linearGradientBlackBottom = LinearGradient(
    colors: [
      Colors.black38,
      Colors.transparent,
    ],
    begin: AlignmentDirectional.bottomCenter,
    end: AlignmentDirectional.topCenter,
  );

  static const linearGradientBlackBottomToCenter = LinearGradient(
    colors: [
      Color(0xD0000000),
      Colors.transparent,
    ],
    begin: AlignmentDirectional.bottomCenter,
    end: AlignmentDirectional.center,
  );

  static const shimmerGradient = LinearGradient(
    colors: [
      AppColors.gray01,
      AppColors.gray04,
    ],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
  );

  static blackLinearGradient({
    bool isLtr = false,
  }) =>
      LinearGradient(
        colors: const [
          AppColors.black00,
          AppColors.transparent,
        ],
        begin: isLtr ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
        end: isLtr ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      );

  ///endregion
}