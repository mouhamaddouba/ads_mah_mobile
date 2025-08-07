import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CodeScannerHeaderView extends StatelessWidget {
  const CodeScannerHeaderView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: AppDimensions.marginOrPadding08,
        end: AppDimensions.marginOrPadding08,
        top: AppDimensions.marginOrPadding50,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconWidget(
            onTap: () async {
              context.pop();
            },
            iconData: Icons.arrow_back,
            size: AppDimensions.iconSize30,
            backgroundSize: AppDimensions.iconSize40,
          ),

          // Title
          const Expanded(
            flex: 3,
            child: Center(
              child: AppTextWidget(
                'AppStrings.scanner.tr',
                fontSize: AppDimensions.fontSize26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
