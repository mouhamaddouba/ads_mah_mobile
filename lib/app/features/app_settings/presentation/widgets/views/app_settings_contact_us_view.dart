import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/generic/contact_us_sheet/contact_us_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/l10n/app_localization.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../global_widgets/app_list_tile_widget.dart';

class AppSettingsContactUsView extends ConsumerWidget {
  const AppSettingsContactUsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppListTileWidget(
      prefix: AppIconWidget(
        iconData: Icons.contact_support_outlined,
        color: context.theme.colorScheme.primary,
        size: AppDimensions.iconSize22,
      ),
      title: context.localization.contactUs,
      onTap: () async {
        final result = await context.showAppModalBottomSheet(
          isScrollControlled: false,
          widget: const ContactUsSheetView(),
        );
      },
    );
  }
}
