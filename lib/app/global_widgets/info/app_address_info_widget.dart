import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/address_info.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../core/values/constants/app_constants.dart';
import '../app_label_value_widget.dart';
import '../map/app_map_widget.dart';

class AppAddressInfoWidget extends HookWidget {
  final AddressInfo? addressInfo;
  final bool isEnabled;
  final void Function(
    AddressInfo? value,
  )? onChanged;

  const AppAddressInfoWidget({
    super.key,
    this.addressInfo,
    this.isEnabled = true,
    this.onChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final addressInfoState = useState<AddressInfo>(
      addressInfo ?? AddressInfo.defaultObj(),
    );

    final titleController = useTextEditingController(
      text: addressInfoState.value.title ?? '',
    );
    final streetNameController = useTextEditingController(
      text: addressInfoState.value.streetName ?? '',
    );
    final buildingNameController = useTextEditingController(
      text: addressInfoState.value.buildingName ?? '',
    );
    final floorController = useTextEditingController(
      text: addressInfoState.value.floor ?? '',
    );
    final locationLongitudeController = useTextEditingController(
      text: addressInfoState.value.locationLongitude.toString(),
    );
    final locationLatitudeController = useTextEditingController(
      text: addressInfoState.value.locationLatitude.toString(),
    );

    useEffect(
      () {
        void titleListener() {
          addressInfoState.value = addressInfoState.value.copyWith(
            title: titleController.text,
          );

          onChanged?.call(
            addressInfoState.value,
          );
        }

        void streetNameListener() {
          addressInfoState.value = addressInfoState.value.copyWith(
            streetName: streetNameController.text,
          );

          onChanged?.call(
            addressInfoState.value,
          );
        }

        void buildingNameListener() {
          addressInfoState.value = addressInfoState.value.copyWith(
            buildingName: buildingNameController.text,
          );

          onChanged?.call(
            addressInfoState.value,
          );
        }

        void floorListener() {
          addressInfoState.value = addressInfoState.value.copyWith(
            floor: floorController.text,
          );

          onChanged?.call(
            addressInfoState.value,
          );
        }

        void locationLongitudeListener() {
          addressInfoState.value = addressInfoState.value.copyWith(
            locationLongitude: double.tryParse(
              locationLongitudeController.text,
            ),
          );

          onChanged?.call(
            addressInfoState.value,
          );
        }

        void locationLatitudeListener() {
          addressInfoState.value = addressInfoState.value.copyWith(
            locationLatitude: double.tryParse(
              locationLatitudeController.text,
            ),
          );

          onChanged?.call(
            addressInfoState.value,
          );
        }

        titleController.addListener(
          titleListener,
        );
        streetNameController.addListener(
          streetNameListener,
        );
        buildingNameController.addListener(
          buildingNameListener,
        );
        floorController.addListener(
          floorListener,
        );
        locationLongitudeController.addListener(
          locationLongitudeListener,
        );
        locationLatitudeController.addListener(
          locationLatitudeListener,
        );

        return () {
          titleController.removeListener(
            titleListener,
          );

          streetNameController.removeListener(
            streetNameListener,
          );

          buildingNameController.removeListener(
            buildingNameListener,
          );

          floorController.removeListener(
            floorListener,
          );

          locationLongitudeController.removeListener(
            locationLongitudeListener,
          );

          locationLatitudeController.removeListener(
            locationLatitudeListener,
          );
        };
      },
      [
        titleController,
        streetNameController,
        buildingNameController,
        floorController,
        locationLongitudeController,
        locationLatitudeController,
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        AppLabelValueWidget(
          label: context.localization.title,
          valueWidget: AppTextFieldWidget(
            text: addressInfoState.value.title ?? '',
            textController: titleController,
            hintText: AppConstants.spaceText01,
            isEnabled: isEnabled,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Street
        AppLabelValueWidget(
          label: context.localization.streetName,
          valueWidget: AppTextFieldWidget(
            text: addressInfoState.value.streetName ?? '',
            textController: streetNameController,
            hintText: AppConstants.spaceText01,
            isEnabled: isEnabled,
          ),
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Building and Floor
        Row(
          children: [
            // Building
            Expanded(
              child: AppLabelValueWidget(
                label: context.localization.buildingName,
                valueWidget: AppTextFieldWidget(
                  text: addressInfoState.value.buildingName ?? '',
                  textController: buildingNameController,
                  hintText: AppConstants.spaceText01,
                  isEnabled: isEnabled,
                ),
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding10,
            ),

            // Floor
            Expanded(
              child: AppLabelValueWidget(
                label: context.localization.floorNumber,
                valueWidget: AppTextFieldWidget(
                  text: addressInfoState.value.floor ?? '',
                  textController: floorController,
                  hintText: AppConstants.spaceText01,
                  isEnabled: isEnabled,
                ),
              ),
            ),
          ],
        ),

        // Space
        const Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Map
        AppMapWidget(
          locationLongitude: addressInfo?.locationLongitude,
          locationLatitude: addressInfo?.locationLatitude,
          withEdit: isEnabled,
          onChanged: !isEnabled
              ? null
              : (
                  LatLng latLng,
                ) {
                  addressInfoState.value = addressInfoState.value.copyWith(
                    locationLongitude: latLng.longitude,
                    locationLatitude: latLng.latitude,
                  );

                  locationLongitudeController.text = latLng.longitude.toString();
                  locationLatitudeController.text = latLng.latitude.toString();

                  onChanged?.call(
                    addressInfoState.value,
                  );
                },
        ),

        // Space
        // const Gap(
        //   AppDimensions.marginOrPadding10,
        // ),

        // Longitude and Latitude
        // Row(
        //   children: [
        //     // Longitude
        //     Expanded(
        //       child: AppLabelValueWidget(
        //         label: context.localization.longitude,
        //         valueWidget: AppTextFieldWidget(
        //           text: addressInfoState.value.locationLongitude?.toString() ?? '',
        //           textController: locationLongitudeController,
        //           hintText: AppConstants.spaceText01,
        //           isEnabled: isEnabled,
        //           maxLines: 1,
        //           keyboardType: TextInputType.number,
        //         ),
        //       ),
        //     ),
        //
        //     // Space
        //     Gap(
        //       AppDimensions.marginOrPadding10,
        //     ),
        //
        //     // Latitude
        //     Expanded(
        //       child: AppLabelValueWidget(
        //         label: context.localization.latitude,
        //         valueWidget: AppTextFieldWidget(
        //           text: addressInfoState.value.locationLatitude?.toString() ?? '',
        //           textController: locationLatitudeController,
        //           hintText: AppConstants.spaceText01,
        //           isEnabled: isEnabled,
        //           maxLines: 1,
        //           keyboardType: TextInputType.number,
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
      ],
    );
  }
}
