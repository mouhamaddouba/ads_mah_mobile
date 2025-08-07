import 'package:badges/badges.dart' as badges;
import 'package:badges/badges.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';

import '../../l10n/providers/is_rtl_provider.dart';

class AppBadgeWidget extends ConsumerWidget {
  final Widget child;
  final bool showBadge;
  final Widget? badgeContent;
  final Function()? onTap;

  const AppBadgeWidget({
    super.key,
    required this.child,
    this.showBadge = true,
    required this.badgeContent,
    this.onTap,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isRtl = ref.watch(
      isRtlProvider,
    );

    BadgePosition? position;

    if (isRtl) {
      position = badges.BadgePosition.topEnd(
        top: 0,
        end: AppDimensions.marginOrPadding03,
      );
    } else {
      position = badges.BadgePosition.topStart(
        top: 0,
        start: AppDimensions.marginOrPadding03,
      );
    }

    return badges.Badge(
      stackFit: StackFit.passthrough,
      position: position,
      showBadge: showBadge,
      ignorePointer: true,
      onTap: onTap,
      badgeContent: badgeContent,
      badgeStyle: badges.BadgeStyle(
        badgeColor: AppColors.red01,
      ),
      child: child,
    );
  }
}
