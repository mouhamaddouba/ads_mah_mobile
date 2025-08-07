import 'package:collection/collection.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../domain/entities/type_topic_item.dart';
import '../../providers/notifications_type_topic_index_provider.dart';
import '../../providers/notifications_type_topic_item_list_provider.dart';
import '../notifications_type_topic_widget.dart';

class NotificationsTypeTopicListView extends ConsumerWidget {
  const NotificationsTypeTopicListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Consumer(
      builder: (
        BuildContext context,
        WidgetRef ref,
        Widget? widget,
      ) {
        final typeTopicList = ref.watch(
          notificationsTypeTopicItemListProvider,
        );

        return Row(
          children: [
            // Space
            const Gap(
              AppDimensions.marginOrPadding16,
            ),

            // List
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Wrap(
                alignment: WrapAlignment.start,
                spacing: AppDimensions.marginOrPadding10,
                children: typeTopicList.mapIndexed(
                  (
                    int index,
                    TypeTopicItem contentType,
                  ) {
                    return ProviderScope(
                      overrides: [
                        notificationsTypeTopicIndexProvider.overrideWithValue(
                          index,
                        ),
                      ],
                      child: const NotificationsTypeTopicWidget(),
                    );
                  },
                ).toList(),
              ),
            ),

            // Space
            const Gap(
              AppDimensions.marginOrPadding16,
            ),
          ],
        );
      },
    );
  }
}
