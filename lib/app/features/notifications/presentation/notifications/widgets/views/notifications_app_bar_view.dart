import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/routing/notifications_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class NotificationsAppBarView extends ConsumerWidget {
  const NotificationsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isDarkMode = ref.watch(
      isDarkModeProvider,
    );

    return AppSearchBarWidget(
      title: context.localization.notifications,
      onSearch: (
        String? text,
      ) {
        final controller = ref.read(
          notificationsControllerProvider.notifier,
        );
        controller.search(
          searchText: text ?? '',
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
            );
          },
        );
      },
      // suffixAppBar: AppRippleWidget(
      //   onTap: () {
      //     context.notificationsToNotificationUpsert(
      //       id: '',
      //     );
      //   },
      //   child: Ink(
      //     decoration: BoxDecoration(
      //       color: context.theme.scaffoldBackgroundColor,
      //       borderRadius: BorderRadius.circular(
      //         AppDimensions.radius08,
      //       ),
      //     ),
      //     height: AppDimensions.height40,
      //     width: AppDimensions.width40,
      //     child: AppIconWidget(
      //       iconData: Icons.add,
      //       color: context.theme.colorScheme.primary,
      //     ),
      //   ),
      // ),
    );
  }
}
