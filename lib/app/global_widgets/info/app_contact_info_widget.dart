// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:gap/gap.dart';
// import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
// import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
// import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
// import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/contact_info.dart';
// import 'package:ads_mah_mobile/app/features/shared/domain/entities/info/phone_number_info.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_number_info_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/info/app_phone_numbers_info_widget.dart';
//
// class AppContactInfoWidget extends HookWidget {
//   final ContactInfo? contactUserInfo;
//   final bool isEnabled;
//   final ValueChanged<ContactInfo?> onChanged;
//   final bool isWebsiteVisible;
//
//   const AppContactInfoWidget({
//     super.key,
//     required this.contactUserInfo,
//     required this.isEnabled,
//     required this.onChanged,
//     this.isWebsiteVisible = true,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//   ) {
//     final contactInfoState = useState<ContactInfo>(
//       contactUserInfo ?? ContactInfo.defaultObj(),
//     );
//
//     final emailController = useTextEditingController(
//       text: contactInfoState.value.emails ?? [],
//     );
//     final websiteController = useTextEditingController(
//       text: contactInfoState.value.website ?? '',
//     );
//
//     useEffect(
//       () {
//         void emailListener() {
//           contactInfoState.value = contactInfoState.value.copyWith(
//             emails: emailController.text,
//           );
//
//           onChanged(
//             contactInfoState.value,
//           );
//         }
//
//         void websiteListener() {
//           contactInfoState.value = contactInfoState.value.copyWith(
//             website: websiteController.text,
//           );
//
//           onChanged(
//             contactInfoState.value,
//           );
//         }
//
//         emailController.addListener(
//           emailListener,
//         );
//         websiteController.addListener(
//           websiteListener,
//         );
//
//         return () {
//           emailController.removeListener(
//             emailListener,
//           );
//
//           websiteController.removeListener(
//             websiteListener,
//           );
//         };
//       },
//       [
//         emailController,
//         websiteController,
//       ],
//     );
//
//     return Column(
//       children: [
//         // Phone numbers
//         AppPhoneNumbersInfoWidget(
//           phoneNumbers: contactInfoState.value.phoneNumbers ?? [],
//           isEnabled: isEnabled,
//           onChanged: (
//             List<PhoneNumberInfo> value,
//           ) {
//             contactInfoState.value = contactInfoState.value.copyWith(
//               phoneNumbers: value,
//             );
//
//             onChanged(
//               contactInfoState.value,
//             );
//           },
//         ),
//
//         // Space
//         Gap(
//           AppDimensions.marginOrPadding10,
//         ),
//
//         // Whatsapp
//         AppPhoneNumberInfoWidget(
//           phoneNumberInfo: (contactInfoState.value.whatsapps?.isNotEmpty ?? false)
//               ? contactInfoState.value.whatsapps!.first
//               : PhoneNumberInfo.defaultObj(),
//           isEnabled: isEnabled,
//           onChanged: (PhoneNumberInfo value) {
//             contactInfoState.value = contactInfoState.value.copyWith(
//               whatsapps: [
//                 value,
//               ],
//             );
//
//             onChanged(
//               contactInfoState.value,
//             );
//           },
//           labelText: context.localization.whatsappNumber,
//         ),
//
//         // Space
//         Gap(
//           AppDimensions.marginOrPadding10,
//         ),
//
//         // Email
//         AppLabelValueWidget(
//           label: context.localization.email,
//           valueWidget: AppTextFieldWidget(
//             text: contactInfoState.value.emails ?? '',
//             textController: emailController,
//             prefixIconData: Icons.email_outlined,
//             textAlign: TextAlign.start,
//             horizontalPadding: AppDimensions.marginOrPadding08,
//             hintText: AppConstants.spaceText01,
//             isEnabled: isEnabled,
//           ),
//         ),
//
//         // Space
//         if (isWebsiteVisible)
//           Gap(
//             AppDimensions.marginOrPadding10,
//           ),
//
//         // Website
//         if (isWebsiteVisible)
//           AppLabelValueWidget(
//             label: context.localization.website,
//             valueWidget: AppTextFieldWidget(
//               text: contactInfoState.value.website ?? '',
//               textController: websiteController,
//               textAlign: TextAlign.start,
//               hintText: AppConstants.spaceText01,
//               isEnabled: isEnabled,
//             ),
//           ),
//       ],
//     );
//   }
// }
