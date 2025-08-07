import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeletonizerWidget extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const AppSkeletonizerWidget({
    super.key,
    required this.child,
    required this.isLoading,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Skeletonizer(
      enabled: isLoading,
      child: child,
    );
  }
}
