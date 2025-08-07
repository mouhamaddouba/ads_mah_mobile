import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/attachments/core/utils/attachments_utils.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_icon_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../domain/entities/attachment.dart';

class AttachmentWidget extends ConsumerWidget {
  final String title;
  final Attachment attachment;
  final bool isFromRemote;
  final void Function()? onWidgetTap;

  const AttachmentWidget({
    super.key,
    required this.title,
    required this.attachment,
    required this.isFromRemote,
    this.onWidgetTap,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final extension = AttachmentsUtils.getExtension(
      media: attachment.mediaItem,
    );

    return AppTextWidget(
      title,
      maxLines: 1,
      isFlexible: true,
      height: AppDimensions.height30,
      withBackground: true,
      backgroundColor: context.theme.colorScheme.surface,
      backgroundHorizontalPadding: AppDimensions.marginOrPadding06,
      backgroundVerticalPadding: AppDimensions.marginOrPadding06,
      onWidgetTap: onWidgetTap ??
          () {
            AttachmentsUtils.preview(
              media: attachment.mediaItem,
              title: title,
              isFromRemote: isFromRemote,
            );
          },
      prefix: AppIconWidget(
        iconPath: extension.iconPath,
        size: AppDimensions.iconSize16,
      ),
    );
  }
}
