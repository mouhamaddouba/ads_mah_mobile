import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/domain/entities/address.dart' show Address;
import 'package:ads_mah_mobile/app/features/addresses/presentation/addresses_sheet/addresses_sheet_view.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/addresses_translation_provider.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_container_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/utils/app_map_utils.dart';
import '../features/addresses/core/constants/addresses_constants.dart';
import '../features/addresses/providers/saved_address_provider.dart';
import 'app_image_widget.dart';

class AppPreviewAddressWidget extends ConsumerWidget {
  final Address? address;
  final AddressInfo? addressInfo;
  final bool isEnable;

  const AppPreviewAddressWidget({
    super.key,
    required this.address,
    required this.addressInfo,
    this.isEnable = false,
  }) : assert(
          address != null || addressInfo != null,
          'The address and addressInfo can not be null',
        );

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final info = address?.addressInfo ?? addressInfo ?? AddressInfo.defaultObj();

    var title = info.title ?? '';
    final streetName = info.streetName ?? '';
    final buildingName = info.buildingName ?? '';
    final floor = info.floor ?? '';
    final locationLongitude = info.locationLongitude ?? 0.0;
    final locationLatitude = info.locationLatitude ?? 0.0;

    final isCurrentLocation = info.isCurrentLocation;
    if (isCurrentLocation == true) {
      title = ref.watch(
        addressesTranslationProvider(
          AddressesConstants.currentLocation,
        ),
      );
    }

    final mapImageUrl = AppMapUtils.generateMapStaticImageUrl(
      longitude: locationLongitude,
      latitude: locationLatitude,
      zoom: AppDimensions.zoom15.toInt(),
      width: AppDimensions.height200.toInt(),
      height: AppDimensions.width100.toInt(),
      markers: [
        {
          'longitude': locationLongitude,
          'latitude': locationLatitude,
        }
      ],
    );

    return AppContainerWidget(
      onTap: !isEnable
          ? null
          : () async {
              final result = await context.showAppModalBottomSheet(
                constraints: BoxConstraints(
                  maxHeight: context.height * 0.3,
                ),
                widget: AddressesSheetView(
                  id: address?.id ?? '',
                ),
              );
            },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextWidget(
                  title,
                  textColor: context.theme.textTheme.titleMedium?.color!,
                  fontSize: context.theme.textTheme.titleMedium?.fontSize!,
                  fontWeight: FontWeight.w700,
                  maxLines: 1,
                  isExpanded: true,
                  prefix: AppIconWidget(
                    iconData: Icons.location_on_rounded,
                    size: AppDimensions.iconSize14,
                  ),
                ),

                // streetName
                if (streetName.isNotEmpty)
                  _getLabelValueWidget(
                    context: context,
                    label: context.localization.street,
                    value: streetName,
                  ),

                // BuildingName
                if (buildingName.isNotEmpty)
                  _getLabelValueWidget(
                    context: context,
                    label: context.localization.building,
                    value: buildingName,
                  ),

                // FloorNumber
                if (floor.isNotEmpty)
                  _getLabelValueWidget(
                    context: context,
                    label: context.localization.floorNumber,
                    value: floor,
                  ),
              ],
            ),
          ),

          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(
              AppDimensions.radius05,
            ),
            child: AppImageWidget(
              path: mapImageUrl,
              height: AppDimensions.height100,
              width: AppDimensions.width150,
              isRounded: true,
              isCircle: true,
              fit: BoxFit.cover,
              onPressed: () async {
                AppLauncherUtils.launchMap(
                  longitude: locationLongitude,
                  latitude: locationLatitude,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _getLabelValueWidget({
    required BuildContext context,
    required String label,
    double? labelFontSize,
    FontWeight? labelFontWeight,
    required String value,
    double? valueFontSize,
    FontWeight? valueFontWight,
  }) {
    return AppLabelValueWidget(
      label: label,
      labelTextColor: context.theme.textTheme.bodyLarge?.color!,
      labelFontSize: labelFontSize ?? context.theme.textTheme.bodyLarge?.fontSize!,
      labelFontWeight: labelFontWeight ?? context.theme.textTheme.bodyLarge?.fontWeight!,
      isVertical: false,
      isSpaceBetween: false,
      valueWidget: Expanded(
        child: AppTextWidget(
          value,
          fontSize: valueFontSize ?? context.theme.textTheme.bodyLarge?.fontSize!,
          fontWeight: valueFontWight ?? context.theme.textTheme.bodyLarge?.fontWeight!,
          maxLines: 1,
        ),
      ),
    ).addMargin(
      bottom: AppDimensions.marginOrPadding04,
    );
  }
}
