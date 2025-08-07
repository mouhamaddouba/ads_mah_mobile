// import 'package:flutter/material.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
// import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
// import 'package:ads_mah_mobile/app/features/attachments/core/utils/attachments_utils.dart';
// import 'package:ads_mah_mobile/app/features/attachments/domain/entities/attachment.dart';
// import 'package:ads_mah_mobile/app/features/attachments/presentation/attachments/widgets/attachment_widget.dart';
// import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
// import 'package:ads_mah_mobile/app/global_widgets/app_label_value_widget.dart';
//
// import '../../providers/product_details_controller_provider.dart';
//
//
// class ProductDetailsAttachmentsView extends ConsumerWidget {
//   const ProductDetailsAttachmentsView({
//     super.key,
//   });
//
//   @override
//   Widget build(
//     BuildContext context,
//     WidgetRef ref,
//   ) {
//     final product = ref
//         .read(
//           productDetailsControllerProvider,
//         )
//         .product;
//
//     final attachments = product.attachments;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         AppLabelValueWidget(
//           // Title
//           label: context.localization.attachments,
//
//           // Attachments
//           valueWidget: Wrap(
//             direction: Axis.horizontal,
//             spacing: AppDimensions.marginOrPadding10,
//             runSpacing: AppDimensions.marginOrPadding10,
//             children: [
//               for (int index = 0; index < product.attachments!.length; index++)
//                 _getAttachmentWidget(
//                   context: context,
//                   ref: ref,
//                   title: ref.read(
//                     productsAttachmentTranslationProvider(
//                       attachments![index].type,
//                     ),
//                   ),
//                   attachment: attachments[index],
//                 ),
//             ],
//           ),
//         )
//       ],
//     );
//   }
//
//   Widget _getAttachmentWidget({
//     required BuildContext context,
//     required WidgetRef ref,
//     required String title,
//     required Attachment attachment,
//   }) {
//     return AttachmentWidget(
//       title: title,
//       attachment: attachment,
//       isFromRemote: true,
//       onWidgetTap: () async {
//         final authService = ref.read(
//           authServiceProvider,
//         );
//         final departmentId = await authService.departmentId;
//
//         Category? department;
//         var categoryCodeEnum = CategoryCodeEnum.none;
//         final attachmentCodeEnum = ProductsAttachmentEnum.fromCode(
//           code: attachment.type,
//         );
//
//         if (departmentId != null) {
//           final categoriesService = ref.read(
//             categoriesServiceProvider,
//           );
//           department = await categoriesService.get(
//             id: departmentId,
//           );
//           categoryCodeEnum = CategoryCodeEnum.fromCode(
//             code: department?.code ?? '',
//           );
//         }
//
//         final canNotPreview = attachmentCodeEnum.isMaintenanceManual && !categoryCodeEnum.canPreviewProductMaintenanceManual;
//         if (canNotPreview) {
//           context.showToast(
//             context.localization.youCanNotAccess,
//             isError: true,
//           );
//
//           return;
//         }
//
//         AttachmentsUtils.preview(
//           media: attachment.mediaItem,
//           title: title,
//           isFromRemote: true,
//         );
//       },
//     );
//   }
// }
