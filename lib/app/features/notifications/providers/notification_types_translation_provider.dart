import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/constants/enums/notification_types_enum.dart';

// final notificationTypesTranslationProvider = Provider.family.autoDispose<String, String>(
//   (ref, key) {
//     final localization = ref.watch(
//       appLocalizationsProvider,
//     );
//
//     final words = {
//       NotificationTypesEnum.all.key: localization.all,
//       NotificationTypesEnum.mine.key: localization.mine,
//       NotificationTypesEnum.app.key: localization.app,
//     };
//
//     return words[key] ?? '';
//   },
// );
