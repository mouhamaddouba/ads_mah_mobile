import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'map_content.dart';
import 'providers/map_controller_provider.dart';

class MapPage extends ConsumerStatefulWidget {
  final double? locationLongitude;
  final double? locationLatitude;

  const MapPage({
    super.key,
    required this.locationLongitude,
    required this.locationLatitude,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<MapPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          mapControllerProvider.notifier,
        );
        controller.afterViewReady(
          locationLongitude: widget.locationLongitude,
          locationLatitude: widget.locationLatitude,
        );
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return AppBasePage(
      content: const MapContent(),
      withHorizontalPadding: false,
      withGestureDetector: false,
      overlapSystemBars: true,
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
