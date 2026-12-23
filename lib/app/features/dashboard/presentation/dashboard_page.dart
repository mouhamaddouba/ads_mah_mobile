import 'dart:io';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";

import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/enum/dashboard_page_enum.dart';
import 'dashboard_content.dart';
import 'providers/dashboard_controller_provider.dart';
import 'widgets/views/dashboard_bottom_nav_bar_view.dart';
import 'widgets/views/dashboard_drawer_view.dart';

class DashboardPage extends ConsumerStatefulWidget {
  const DashboardPage({
    super.key,
  });

  @override
  DashboardPageState createState() => DashboardPageState();
}

class DashboardPageState extends ConsumerState<DashboardPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () async {
        final controller = ref.read(
          dashboardControllerProvider.notifier,
        );
        await controller.afterViewReady(
          onSuccess: (
            String message,
          ) async {},
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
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
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (
        bool didPop,
        dynamic result,
      ) {
        if (!didPop) {
          final state = ref.read(
            dashboardControllerProvider,
          );
          if (state.selectedPageKey != DashboardPageEnum.home.key) {
            return;
          }

          context.showAlertDialog(
            message: context.localization.areYouSureToExitTheApp,
            dialogTypeEnum: DialogTypeEnum.neutral,
            onOk: () {
              exit(
                0,
              );
            },
            onCancel: () {
              context.pop();
            },
          );
        }
      },
      child: AppBasePage(
        content: DashboardContent(),
        drawer: DashboardDrawerView(),
        bottomNavigationBar: const DashboardBottomNavBarView(),
        withHorizontalPadding: false,
        backgroundColor: AppColors.transparent,
        withForcedSafeArea: false,
        overlapSystemBars: true,
        statusBarColor: context.theme.colorScheme.primary,
      ),
    );
  }
}