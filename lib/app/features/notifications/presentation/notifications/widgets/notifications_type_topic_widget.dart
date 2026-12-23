import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_type_topic_index_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/notifications_type_topic_item_list_provider.dart';

class NotificationsTypeTopicWidget extends ConsumerWidget {
  const NotificationsTypeTopicWidget({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final typeTopicList = ref.watch(
      notificationsTypeTopicItemListProvider,
    );

    final index = ref.watch(
      notificationsTypeTopicIndexProvider,
    );

    final currentTypeTopicEnum = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.typeTopicEnum,
      ),
    );

    final isLoading = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final isPaging = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.isPaging,
      ),
    );

    final item = typeTopicList[index];

    final isSelected = item.typeTopicEnum == currentTypeTopicEnum;

    return AppTextWidget(
      item.titleTranslated,
      fontSize: AppDimensions.fontSize14,
      isChip: true,
      withBackground: true,
      withBorder: isSelected,
      borderColor: isSelected ? context.theme.colorScheme.primary : context.theme.colorScheme.surface,
      onWidgetTap: isPaging || isLoading
          ? null
          : () {
              final controller = ref.read(
                notificationsControllerProvider.notifier,
              );
              controller.onTypeTopicEnumTap(
                typeTopicEnum: item.typeTopicEnum,
                onFailure: (
                  String message,
                  DialogTypeEnum dialogTypeEnum,
                ) async {
                  await context.showAlertDialog<void>(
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
}
