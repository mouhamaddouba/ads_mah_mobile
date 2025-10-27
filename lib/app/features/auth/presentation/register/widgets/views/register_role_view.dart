// import 'package:collection/collection.dart';
// import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
// import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_drop_down_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

// import '../../../../core/values/enums/auth_roles_enum.dart';
// import '../../providers/register_controller_provider.dart';
// import '../../providers/roles_translation_provider.dart';

// class RegisterRoleView extends HookConsumerWidget {
//   const RegisterRoleView({
//     super.key,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final role = ref
//         .read(
//           registerControllerProvider,
//         )
//         .role;

//     final roleState = useState<String>(
//       role,
//     );

//     return AppLabelValueWidget(
//       label: context.localization.accountType,
//       valueWidget: AppDropDownWidget<AuthRolesEnum>(
//         value: _getSelectedItem(
//           role: roleState.value,
//         ),
//         items: AuthRolesEnum.canRegister,
//         builder: (
//           BuildContext context,
//           int index,
//         ) {
//           return AppTextWidget(
//             _displayedText(
//               ref: ref,
//               role: _getSelectedItem(
//                 role: AuthRolesEnum.canRegister[index].key,
//               ),
//             ),
//             withBackground: true,
//             backgroundVerticalPadding: AppDimensions.marginOrPadding10,
//           );
//         },
//         selectedItem: AppTextWidget(
//           ref.read(
//             rolesTranslationProvider(
//               roleState.value,
//             ),
//           ),
//           withBackground: true,
//           suffix: AppIconWidget(
//             iconData: Icons.arrow_drop_down_rounded,
//           ),
//         ),
//         onChanged: (
//           AuthRolesEnum? value,
//         ) {
//           final newValue = value?.key ?? AuthRolesEnum.canRegister[0].key;
//           roleState.value = newValue;

//           final controller = ref.read(
//             registerControllerProvider.notifier,
//           );
//           controller.updateRole(
//             value: roleState.value,
//           );
//         },
//       ),
//     );
//   }

//   AuthRolesEnum _getSelectedItem({
//     required String role,
//   }) {
//     final roles = AuthRolesEnum.canRegister;

//     final result = roles.firstWhereOrNull(
//       (element) => element.key == role,
//     );

//     if (result == null) {
//       return roles[0];
//     }

//     return result;
//   }

//   String _displayedText({
//     required AuthRolesEnum role,
//     required WidgetRef ref,
//   }) =>
//       ref.read(
//         rolesTranslationProvider(
//           role.key,
//         ),
//       );
// }
