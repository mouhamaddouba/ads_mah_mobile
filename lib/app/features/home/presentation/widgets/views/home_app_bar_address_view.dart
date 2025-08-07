import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/core/constants/addresses_constants.dart';
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/addresses_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/addresses_translation_provider.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/saved_address_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

import '../../../../../global_widgets/app_text_widget.dart';

class HomeAppBarAddressView extends ConsumerWidget {
  const HomeAppBarAddressView({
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

    var title = address.addressInfo.title ?? '';
    final isCurrentLocation = address.isCurrentLocation;
    if (isCurrentLocation) {
      title = ref.watch(
        addressesTranslationProvider(
          AddressesConstants.currentLocation,
        ),
      );
    }

    return AppTextWidget(
      title,
      textAlign: TextAlign.start,
      textColor: context.theme.colorScheme.onPrimary,
      fontSize: context.theme.textTheme.titleLarge!.fontSize!,
      maxLines: 1,
      isExpanded: false,
      isFlexible: false,
      height: AppDimensions.height40,
      withBackground: true,
      backgroundColor: AppColors.transparent,
      backgroundHorizontalPadding: AppDimensions.marginOrPadding02,
      onWidgetTap: () async {
        final result = await context.showAppModalBottomSheet(
          constraints: BoxConstraints(
            maxHeight: context.height * 0.3,
          ),
          widget: AddressesSheetView(
            id: address.id,
          ),
        );
      },
      prefixSpace: AppDimensions.marginOrPadding02,
      prefix: AppIconWidget(
        iconData: MdiIcons.mapMarkerRadiusOutline,
        color: context.theme.colorScheme.onPrimary,
      ),
      suffixSpace: AppDimensions.marginOrPadding02,
      // suffix: AppIconWidget(
      //   iconData: Icons.arrow_drop_down_rounded,
      // ),
    );
  }
}
