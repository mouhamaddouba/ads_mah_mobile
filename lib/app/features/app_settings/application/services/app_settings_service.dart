// import 'dart:convert';
//
// import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
// import 'package:ads_mah_mobile/app/core/storage/app_storage.dart';
// import 'package:ads_mah_mobile/app/core/storage/app_storage_provider.dart';
// import 'package:ads_mah_mobile/app/core/themes/providers/theme_data_provider.dart';
// import 'package:ads_mah_mobile/app/features/related_content/features/tags/core/constants/enums/tag_type_enum.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
//
//
// import '../../domain/tag_color_app_setting_item.dart';
//
// class AppSettingsService {
//   final Ref ref;
//
//   AppSettingsService({
//     required this.ref,
//   });
//
//   List<TagColorAppSettingItem> getTagsColorsItems() {
//     final themeData = ref.watch(
//       themeDataProvider,
//     );
//
//     final defaultTagsColors = TagTypeEnum.colorful.map(
//       (element) {
//         return TagColorAppSettingItem.defaultObj().copyWith(
//           prefix: element.prefix,
//           key: element.key,
//           color: themeData.colorScheme.primary.colorToHex(),
//         );
//       },
//     ).toList();
//
//     final appStorage = ref.read(
//       appStorageProvider,
//     );
//
//     final tagsColorsJson = appStorage.read(
//       key: AppStorage.tagsColors,
//       defaultValue: jsonEncode(
//         defaultTagsColors,
//       ),
//     );
//
//     final tagsColorsJsonItems = jsonDecode(
//       tagsColorsJson,
//     );
//
//     return (tagsColorsJsonItems as List)
//         .map<TagColorAppSettingItem>(
//           (element) => TagColorAppSettingItem.fromJson(
//             element,
//           ),
//         )
//         .toList();
//   }
// }
