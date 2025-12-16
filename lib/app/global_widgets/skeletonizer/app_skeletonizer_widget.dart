import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeletonizerWidget extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  final bool isLeaf;
  final bool isShade;
  final bool isIgnore;
  final Widget? replaceWidget;

  const AppSkeletonizerWidget({
    super.key,
    required this.child,
    required this.isLoading,
    this.isLeaf = false,
    this.isShade = false,
    this.isIgnore = false,
    this.replaceWidget,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return _skeletonizer(
      isLoading: isLoading,
      child: () {
        if (isLeaf) {
          return _leaf(
            isLoading: isLoading,
            child: child,
          );
        }

        if (isShade) {
          return _shade(
            isLoading: isLoading,
            child: child,
          );
        }

        if (isIgnore) {
          return _ignore(
            isLoading: isLoading,
            child: child,
          );
        }

        final isReplace = replaceWidget != null;
        if (isReplace) {
          return _replace(
            isLoading: isLoading,
            child: child,
            replacement: !isLeaf
                ? replaceWidget!
                : _leaf(
                    isLoading: isLoading,
                    child: replaceWidget!,
                  ),
          );
        }

        return child;
      }(),
    );
  }

  Widget _skeletonizer({
    required bool isLoading,
    required Widget child,
  }) {
    return Skeletonizer(
      enabled: isLoading,
      // containersColor: AppColors.transparent,
      child: child,
    );
  }

  Widget _leaf({
    required bool isLoading,
    required Widget child,
  }) {
    return Skeleton.leaf(
      enabled: isLoading,
      child: child,
    );
  }

  Widget _ignore({
    required bool isLoading,
    required Widget child,
  }) {
    return Skeleton.ignore(
      ignore: isLoading,
      child: child,
    );
  }

  Widget _shade({
    required bool isLoading,
    required Widget child,
  }) {
    return Skeleton.shade(
      shade: isLoading,
      child: child,
    );
  }

  Widget _replace({
    required bool isLoading,
    required Widget child,
    required Widget replacement,
  }) {
    return Skeleton.replace(
      replacement: replacement,
      replace: isLoading,
      child: child,
    );
  }
}