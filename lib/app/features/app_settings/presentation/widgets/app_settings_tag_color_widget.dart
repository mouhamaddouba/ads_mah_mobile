// import 'package:flutter/material.dart';
// import 'package:gap/gap.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
// import 'package:ads_mah_mobile/app/core/extensions/string_extensions.dart';
// import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
// import 'package:ads_mah_mobile/app/features/generic/choose_color_sheet/choose_color_sheet_view.dart';
// // import 'package:ads_mah_mobile/app/features/related_content/features/tags/presentation/tags/providers/tags_titles_provider.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
// import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
//
// import '../providers/map_controller_provider.dart';
// import '../providers/app_settings_tags_colors_index_provider.dart';
//
// class AppSettingsTagColorWidget extends ConsumerWidget {
//   const AppSettingsTagColorWidget({
//     super.key,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final index = ref.read(
//       appSettingsTagsColorsIndexProvider,
//     );
//
//     final viewModels = ref.watch(
//       appSettingsControllerProvider.select(
//         (value) => value.tagColorSettingViewModels,
//       ),
//     );
//
//     final item = viewModels[index];
//
//     // final title = ref.read(
//     //   tagsTitlesProvider(
//     //     item.data.key,
//     //   ),
//     // );
//
//     return Container(
//       decoration: BoxDecoration(
//         borderRadius: const BorderRadiusDirectional.all(
//           Radius.circular(
//             AppDimensions.radius08,
//           ),
//         ),
//         color: context.theme.scaffoldBackgroundColor,
//       ),
//       child: AppRippleWidget(
//         onTap: () async {
//           final result = await context.showAppModalBottomSheet(
//             widget: const ChooseColorSheetView(),
//           );
//
//           if (result != null) {
//             ref
//                 .read(
//                   appSettingsControllerProvider.notifier,
//                 )
//                 .changeTagColor(
//                   color: result[AppRouterKeys.selectedColor],
//                   prefix: item.data.prefix,
//                 );
//           }
//         },
//         borderRadius: const BorderRadius.all(
//           Radius.circular(
//             AppDimensions.radius08,
//           ),
//         ),
//         child: Container(
//           padding: const EdgeInsetsDirectional.all(
//             AppDimensions.marginOrPadding10,
//           ),
//           decoration: const BoxDecoration(
//             borderRadius: BorderRadiusDirectional.all(
//               Radius.circular(
//                 AppDimensions.radius08,
//               ),
//             ),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // Title
//               Expanded(
//                 child: AppTextWidget(
//                   title,
//                   fontSize: AppDimensions.fontSize16,
//                   fontWeight: FontWeight.w400,
//                   textColor: context.theme.textTheme.titleMedium!.color,
//                 ),
//               ),
//
//               // Space
//               const Gap(
//                 AppDimensions.marginOrPadding10,
//               ),
//
//               // Color
//               Container(
//                 width: AppDimensions.width20,
//                 height: AppDimensions.height20,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: item.data.color.hexToColor,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
