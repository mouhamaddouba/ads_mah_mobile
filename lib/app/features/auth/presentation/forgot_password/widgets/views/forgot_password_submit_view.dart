// import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
// import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/providers/forgot_password_controller_provider.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_button_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';

// class ForgotPasswordSubmitView extends ConsumerWidget {
//   const ForgotPasswordSubmitView({
//     super.key,
//   });

//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final isLoading = ref.watch(
//       forgotPasswordControllerProvider.select(
//         (value) => value.isLoading,
//       ),
//     );

//     final isPhoneNumberOrEmailValid = ref.watch(
//       forgotPasswordControllerProvider.select(
//         (value) => value.isPhoneNumberOrEmailValid,
//       ),
//     );

//     return isLoading
//         ? const AppProgressWidget()
//         : AppButtonWidget(
//             text: context.localization.send,
//             isGradient: false,
//             disabled: !isPhoneNumberOrEmailValid,
//             onPressed: () {
//               final controller = ref.read(
//                 forgotPasswordControllerProvider.notifier,
//               );

//               controller.forgotPassword();
//             },
//           );
//   }
// }