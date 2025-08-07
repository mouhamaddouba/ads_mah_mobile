import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';

import 'widgets/views/map_actions_view.dart';
import 'widgets/views/map_view.dart';

class MapContent extends StatelessWidget {
  const MapContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Stack(
      children: [
        // Map
        Positioned.fill(
          child: MapView(),
        ),

        // Actions
        PositionedDirectional(
          top: AppDimensions.marginOrPadding40,
          start: AppDimensions.marginOrPadding10,
          end: AppDimensions.marginOrPadding10,
          child: MapActionsView(),
        ),
      ],
    );
  }
}
