import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_launcher_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/addresses/providers/addresses_translation_provider.dart';
import 'package:ads_mah_mobile/app/features/generic/general_operations_sheet/general_operations_sheet_view.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/constants/addresses_constants.dart';
import '../../../domain/entities/address.dart';
import '../../../providers/addresses_service_provider.dart';
import '../../addresses_upsert_sheet/addresses_upsert_sheet_view.dart';
import '../providers/addresses_sheet_address_index_provider.dart';
import '../providers/addresses_sheet_controller_provider.dart';

class AddressWidget extends ConsumerWidget {
  const AddressWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      addressesSheetControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final viewModels = ref.watch(
      addressesSheetControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    final index = ref.read(
      addressesSheetIndexProvider,
    );

    final viewModel = viewModels[index];

    final address = viewModel.data;
    final isSelected = viewModel.isSelected;
    final addressInfo = address.addressInfo;

    var title = addressInfo.title ?? '';
    final isCurrentLocation = address.isCurrentLocation;
    if (isCurrentLocation) {
      title = ref.watch(
        addressesTranslationProvider(
          AddressesConstants.currentLocation,
        ),
      );
    }

    final streetName = addressInfo.streetName;
    final buildingName = addressInfo.buildingName;
    final floor = addressInfo.floor;
    final locationLongitude = addressInfo.locationLongitude;
    final locationLatitude = addressInfo.locationLatitude;

    return AppRippleWidget(
      onTap: () async {
        final addressesService = ref.read(
          addressesServiceProvider,
        );

        await addressesService.save(
          address: address,
        );

        context.pop();
      },
      onLongPress: isCurrentLocation
          ? null
          : () {
              _deleteAndEdit(
                context: context,
                ref: ref,
                address: Address(
                  id: viewModel.data.id,
                  addressInfo: viewModel.data.addressInfo,
                ),
              );
            },
      child: Column(
        children: [
          Ink(
            padding: EdgeInsetsDirectional.all(
              AppDimensions.marginOrPadding08,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                AppDimensions.radius08,
              ),
              border: !isSelected
                  ? null
                  : Border.all(
                      color: context.theme.colorScheme.primary,
                      width: AppDimensions.width01,
                    ),
            ),
            child: AppRippleWidget(
              borderRadius: const BorderRadius.all(
                Radius.circular(
                  AppDimensions.radius05,
                ),
              ),
              child: AppSkeletonizerWidget(
                isLoading: isLoading,
                child: Column(
                  children: [
                    // Info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Title
                        Expanded(
                          child: AppLabelValueWidget(
                            value: title,
                            isVertical: false,
                            isSpaceBetween: false,
                          ),
                        ),

                        // Icon
                        AppIconWidget(
                          iconData: Icons.location_on_outlined,
                          color: context.theme.colorScheme.primary,
                          onTap: () async {
                            await AppLauncherUtils.launchMap(
                              longitude: locationLongitude ?? 0.0,
                              latitude: locationLatitude ?? 0.0,
                            );
                          },
                        )
                      ],
                    ),

                    // // Street
                    // if (!isCurrentLocation)
                    //   AppLabelValueWidget(
                    //     label: context.localization.streetName,
                    //     value: streetName,
                    //     isVertical: false,
                    //     isSpaceBetween: false,
                    //   ),
                    //
                    // // Building
                    // if (!isCurrentLocation)
                    //   AppLabelValueWidget(
                    //     label: context.localization.buildingName,
                    //     value: buildingName,
                    //     isVertical: false,
                    //     isSpaceBetween: false,
                    //   ),
                    //
                    // // Floor
                    // if (!isCurrentLocation)
                    //   AppLabelValueWidget(
                    //     label: context.localization.floorNumber,
                    //     value: floor,
                    //     isVertical: false,
                    //     isSpaceBetween: false,
                    //   ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAndEdit({
    required BuildContext context,
    required WidgetRef ref,
    required Address address,
  }) async {
    final result = await context.showAppModalBottomSheet(
      isScrollControlled: false,
      widget: GeneralOperationSheetView(
        withEdit: true,
        withDelete: true,
        onDelete: () async {
          context.pop();

          await context.showAlertDialog(
            message: context.localization.areYouSureToDelete,
            dialogTypeEnum: DialogTypeEnum.danger,
            textOk: context.localization.delete,
            onCancel: () {
              context.pop();
            },
            onOk: () async {
              context.pop();
              final controller = ref.read(
                addressesSheetControllerProvider.notifier,
              );

              await controller.delete(
                id: address.id,
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog();
                },
                onSuccess: (String message) {
                  controller.refresh(
                    onFailure: (
                      message,
                      dialogTypeEnum,
                    ) async {
                      await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
                    },
                  );
                },
              );
            },
          );
        },
        onEdit: () async {
          context.pop();

          final result = await context.showAppModalBottomSheet(
            widget: AddressesUpsertSheetView(
              address: address,
            ),
          );

          final controller = ref.read(
            addressesSheetControllerProvider.notifier,
          );

          controller.refresh(
            onFailure: (
              message,
              dialogTypeEnum,
            ) async {
              await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
            },
          );
        },
      ),
    );
  }
}
