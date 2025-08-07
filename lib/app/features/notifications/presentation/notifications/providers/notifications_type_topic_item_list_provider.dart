import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../core/constants/enums/notification_types_enum.dart';
import '../../../domain/entities/type_topic_item.dart';

final notificationsTypeTopicItemListProvider = Provider.autoDispose<List<TypeTopicItem>>(
  (ref) {
    final localizations = ref.read(
      appLocalizationsProvider,
    );

    return [
      // All
      TypeTopicItem(
        typeTopicEnum: NotificationsTypeTopicEnum.all,
        titleTranslated: localizations.all,
      ),

      // Mine
      TypeTopicItem(
        typeTopicEnum: NotificationsTypeTopicEnum.mine,
        titleTranslated: localizations.mine,
      ),

      // App
      TypeTopicItem(
        typeTopicEnum: NotificationsTypeTopicEnum.app,
        titleTranslated: localizations.app,
      ),
    ];
  },
);
