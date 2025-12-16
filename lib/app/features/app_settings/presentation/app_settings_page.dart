import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/providers/app_settings_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/app_settings/presentation/widgets/views/app_settings_app_bar_view.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'app_settings_content.dart';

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
    return
        // PopScope(
        // canPop: false,
        // onPopInvokedWithResult: (
        //   bool canPop,
        //   dynamic result,
        // ) {
        // final dashboardController = ref.read(
        //   dashboardControllerProvider.notifier,
        // );
        // dashboardController.toFirsPage();
        // },
        // child:
        AppBasePage(
      appBar: AppSettingsAppBarView(
        openDrawer: widget.openDrawer,
      ),
      backgroundColor: context.theme.colorScheme.surface,
      content: const AppSettingsContent(),
    );
    // );
  }

  @override
  void dispose() {
    super.dispose();
  }
}