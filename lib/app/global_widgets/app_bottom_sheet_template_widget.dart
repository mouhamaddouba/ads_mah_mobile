import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:flutter/material.dart';

import '../core/values/app_dimensions.dart';
import 'app_handle_widget.dart';

class AppBottomSheetTemplateWidget extends StatelessWidget {
  final Widget? header;
  final Widget content;
  final double? maxHeight;
  final double heightHeaderOffset;
  final Color? backgroundColor;
  final String? barrierLabel;

  const AppBottomSheetTemplateWidget({
    super.key,
    this.header,
    required this.content,
    this.maxHeight,
    this.heightHeaderOffset = AppDimensions.zero,
    this.backgroundColor,
    this.barrierLabel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // onTap: () {
      //   AppUiUtils.unFocusAll(context);
      // },
      child: Container(
        padding: EdgeInsets.only(
          bottom: context.paddingBottom,
        ),
        constraints: BoxConstraints(
          maxHeight: maxHeight ?? context.height,
        ),
        decoration: BoxDecoration(
          color: backgroundColor ?? context.theme.scaffoldBackgroundColor,
          borderRadius: const BorderRadiusDirectional.only(
            topStart: Radius.circular(
              AppDimensions.radius08,
            ),
            topEnd: Radius.circular(
              AppDimensions.radius08,
            ),
          ),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadiusDirectional.only(
            topStart: Radius.circular(
              AppDimensions.radius08,
            ),
            topEnd: Radius.circular(
              AppDimensions.radius08,
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(
              top: AppDimensions.marginOrPadding08,
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle
                Center(
                  child: const AppHandleWidget().addMargin(
                    bottom: header != null ? AppDimensions.marginOrPadding10 : AppDimensions.zero,
                  ),
                ),

                // Header
                if (header != null)
                  header!.addMargin(
                    bottom: AppDimensions.marginOrPadding10,
                  ),

                // Content
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: (maxHeight ?? AppDimensions.appBottomSheetTemplateHeight) - heightHeaderOffset, // 0.0, heightHeaderOffset
                    ),
                    child: content,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
