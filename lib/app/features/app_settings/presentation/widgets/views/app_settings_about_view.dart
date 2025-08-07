import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/routing/dashboard_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsAboutView extends ConsumerWidget {
  const AppSettingsAboutView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppListTileWidget(
      prefix: AppIconWidget(
        iconData: Icons.info_outline_rounded,
        color: context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      title: context.localization.about,
      onTap: () async {
        context.toAbout();
      },
    );
  }
}
