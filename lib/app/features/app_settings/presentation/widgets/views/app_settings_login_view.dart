import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/addresses_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/saved_address_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../global_widgets/app_list_tile_widget.dart';
import '../../providers/app_settings_controller_provider.dart';

class AppSettingsLoginView extends ConsumerWidget {
  const AppSettingsLoginView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isGuest = ref.watch(
      appSettingsControllerProvider.select(
        (value) => value.isGuest,
      ),
    );

    if (!isGuest) {
      return SizedBox.shrink();
    }

    return AppListTileWidget(
      title: context.localization.login,
      titleColor: context.theme.colorScheme.onPrimary,
      background: context.theme.colorScheme.secondary,
      prefix: AppIconWidget(
        iconData: Icons.login_rounded,
        color: context.theme.colorScheme.onPrimary,
        size: AppDimensions.iconSize22,
      ),
      onTap: () async {
        context.goNamed(
          AppRouterEnum.login.name,
        );
      },
    );
  }
}
