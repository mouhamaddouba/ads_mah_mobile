// import 'package:flutter/material.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_text_field_widget.dart';
//
// import '../../hook/notification_upsert_content_hook.dart';
// import '../../providers/notification_upsert_controller_provider.dart';
//
// class NotificationUpsertContentView extends HookConsumerWidget {
//   const NotificationUpsertContentView({
//     super.key,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final notification = ref
//         .read(
//           notificationUpsertControllerProvider,
//         )
//         .notification;
//
//     final title = notification.title;
//
//     final nameTextEditingController = useNotificationUpsertContent(
//       initialText: title,
//       ref: ref,
//     );
//
//     useEffect(
//       () {
//         if (nameTextEditingController.text != title) {
//           nameTextEditingController.text = title;
//         }
//
//         return () {};
//       },
//     );
//
//     return AppLabelValueWidget(
//       label: context.localization.content,
//       valueWidget: AppTextFieldWidget(
//         textAlign: TextAlign.start,
//         enableSuggestions: false,
//         autocorrect: false,
//         textController: nameTextEditingController,
//         text: title,
//         hintText: ' ',
//         maxLines: 3,
//         minLines: 3,
//         textInputAction: TextInputAction.done,
//       ),
//       isRequired: true,
//     );
//   }
// }