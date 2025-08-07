import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/routing/notifications_routing.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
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
      suffixAppBar: AppIconWidget(
        iconData: Icons.add,
        color: isDarkMode ? context.theme.colorScheme.onPrimary : context.theme.colorScheme.primary,
        onTap: () {
          context.notificationsToNotificationUpsert(
            id: '',
          );
        },
      ),
    );
  }
}
