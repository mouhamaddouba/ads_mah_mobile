import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/providers/app_settings_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_settings_content.dart';

/// Account tab of the dashboard (also reachable as its own route).
class AppSettingsPage extends ConsumerStatefulWidget {
  final void Function() openDrawer;

  const AppSettingsPage({
    super.key,
    required this.openDrawer,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SettingsPageState();
}

class _SettingsPageState extends ConsumerState<AppSettingsPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        if (!mounted) return;
        final controller = ref.read(
          appSettingsControllerProvider.notifier,
        );

        controller.prepareInitialData();
      },
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Material(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: const AppSettingsContent(),
    );
  }
}
