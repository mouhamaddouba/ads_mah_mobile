import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'code_scanner_content.dart';

class CodeScannerPage extends StatelessWidget {
  const CodeScannerPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    const backgroundColor = AppColors.transparent;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: AppDimensions.zero,
        backgroundColor: backgroundColor,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: backgroundColor,
          statusBarBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      body: const CodeScannerContent(),
    );
  }
}
