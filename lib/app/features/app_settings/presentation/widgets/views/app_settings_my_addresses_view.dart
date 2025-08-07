import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/addresses_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/saved_address_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../global_widgets/app_list_tile_widget.dart';
import '../../providers/app_settings_controller_provider.dart';

class AppSettingsMyAddressesView extends ConsumerWidget {
  const AppSettingsMyAddressesView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final address = ref.watch(
      savedAddressProvider,
    );

    final isGuest = ref.watch(
      appSettingsControllerProvider.select(
        (value) => value.isGuest,
      ),
    );

    return AppListTileWidget(
      title: context.localization.myAddresses,
      titleColor: isGuest ? context.theme.disabledColor : null,
      prefix: AppIconWidget(
        iconData: Icons.location_on_outlined,
        color: isGuest ? context.theme.disabledColor : context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),

      onTap: isGuest
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                constraints: BoxConstraints(
                  maxHeight: context.height * 0.3,
                ),
                widget: AddressesSheetView(
                  id: address.id,
                ),
              );
            },
    );
  }
}
