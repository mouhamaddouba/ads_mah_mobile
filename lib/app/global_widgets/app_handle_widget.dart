import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';
import 'app_container_widget.dart';

class AppHandleWidget extends StatelessWidget {
  const AppHandleWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppContainerWidget(
      width: AppDimensions.bottomSheetHandleWidth,
      height: AppDimensions.bottomSheetHandleHeight,
      color: context.theme.textTheme.titleSmall!.color,
    );
  }
}
