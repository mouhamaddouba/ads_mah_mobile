import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';

import '../core/values/constants/app_constants.dart';

class AppRefreshIndicatorWidget extends StatelessWidget {
  final Widget child;
  final Future<void> Function() onRefresh;

  const AppRefreshIndicatorWidget({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return LiquidPullToRefresh(
      onRefresh: onRefresh,
      color: context.theme.colorScheme.primary.applyOpacity(),
      backgroundColor: context.theme.colorScheme.onPrimary,
      springAnimationDurationInMilliseconds: AppConstants.springAnimationDurationInMillisecondsForRefreshIndicator,
      animSpeedFactor: AppConstants.animSpeedFactorForRefreshIndicator,
      child: child,
    );
  }
}
