import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_button_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/map_controller_provider.dart';

class MapActionsView extends StatelessWidget {
  const MapActionsView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Back
        AppBackWidget(
          color: context.theme.colorScheme.secondary,
          backgroundColor: context.theme.colorScheme.surface.applyOpacity(
            value: AppConstants.opacity_03,
          ),
        ),

        // Space
        Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Save
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? widget,
          ) {
            return AppIconButtonWidget(
              iconData: Icons.check,
              color: context.theme.colorScheme.secondary,
              backgroundColor: context.theme.colorScheme.surface.applyOpacity(
                value: AppConstants.opacity_03,
              ),
              onTap: () {
                final state = ref.read(
                  mapControllerProvider,
                );

                context.pop(
                  {
                    AppRouterKeys.locationLongitude: state.locationLongitude,
                    AppRouterKeys.locationLatitude: state.locationLatitude,
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }
}
