import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/core/values/constants/enums/app_contact_enum.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_container_widget.dart';

class AppContactBassWidget extends StatelessWidget {
  final String text;
  final String? imagePath;
  final void Function()? onWidgetTap;
  final bool isExpanded;
  final bool withMarginBottom;

  const AppContactBassWidget({
    super.key,
    required this.text,
    required this.imagePath,
    required this.onWidgetTap,
    this.isExpanded = true,
    this.withMarginBottom = true,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final bool imagePathIsNull = imagePath.isNullOrEmpty;

    return AppContainerWidget(
      width: context.width,
      onTap: onWidgetTap,
      child: AppTextWidget(
        text,
        isChip: true,
        // withBackground: true,
        isExpanded: isExpanded,
        textDirection: imagePathIsNull ? null : text.textDirection,
        prefix: imagePathIsNull
            ? null
            : AppImageWidget(
                width: AppDimensions.width24,
                height: AppDimensions.height24,
                color: context.theme.textTheme.headlineSmall!.color,
                path: imagePath,
              ),
      ),
    ).addMargin(
      bottom: withMarginBottom ? AppDimensions.marginOrPadding10 : AppDimensions.zero,
    );
  }
}
