import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/values/app_dimensions.dart';
import '../../../features/attachments/core/utils/attachments_utils.dart';
import '../../app_icon_widget.dart';
import '../../app_text_widget.dart';

class AppAttachmentWidget extends HookConsumerWidget {
  final Media media;
  final bool isEnabled;
  final bool isForeDeleteEnabled;
  final Function(
    Media media,
  )? onChanged;
  final Function(
    Media media,
  )? onDeleted;

  final bool isFromRemote;

  const AppAttachmentWidget({
    super.key,
    required this.media,
    this.isEnabled = true,
    this.isForeDeleteEnabled = false,
    this.onChanged,
    this.onDeleted,
    required this.isFromRemote,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final extension = AttachmentsUtils.getExtension(
      media: media,
    );

    return AppTextWidget(
      media.name,
      textColor: isEnabled ? null : context.disabledColor,
      maxLines: 1,
      withBackground: true,
      backgroundColor: context.theme.colorScheme.surface,
      backgroundHorizontalPadding: AppDimensions.marginOrPadding08,
      backgroundVerticalPadding: AppDimensions.marginOrPadding08,
      onWidgetTap: () {
        AttachmentsUtils.preview(
          media: media,
          title: media.name,
          isFromRemote: isFromRemote,
        );
      },
      prefix: AppIconWidget(
        iconPath: extension.iconPath,
        size: AppDimensions.iconSize16,
        color: isEnabled ? null : context.disabledColor,
      ),
      suffix: !isEnabled && !isForeDeleteEnabled
          ? null
          : AppIconWidget(
              iconData: Icons.clear_rounded,
              size: AppDimensions.iconSize20,
              color: AppColors.red01,
              onTap: () {
                onDeleted?.call(
                  media,
                );
              },
            ),
    );
  }
}
