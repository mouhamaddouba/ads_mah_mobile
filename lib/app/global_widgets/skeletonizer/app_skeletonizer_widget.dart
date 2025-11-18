import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeletonizerWidget extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  // final bool isLeafWidget;
  final bool isShadeWidget;
  final bool isIgnoreWidget;
  final Widget? replaceWidget;

  const AppSkeletonizerWidget({
    super.key,
    required this.child,
    required this.isLoading,
    // this.isLeafWidget = false,
    this.isShadeWidget = false,
    this.isIgnoreWidget = false,
    this.replaceWidget,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    // if (isLeafWidget) {
    //   return Skeleton.leaf(
    //     enabled: isLoading,
    //     child: child,
    //   );
    // }

    if (isShadeWidget) {
      return Skeleton.shade(
        shade: isLoading,
        child: child,
      );
    }

    if (isIgnoreWidget) {
      return Skeleton.ignore(
        ignore: isLoading,
        child: child,
      );
    }

    if (replaceWidget != null) {
      return Skeleton.replace(
        replacement: replaceWidget!,
        replace: isLoading,
        child: child,
      );
    }

    return Skeletonizer(
      enabled: isLoading,
      // containersColor: AppColors.transparent,
      child: child,
    );
  }
}