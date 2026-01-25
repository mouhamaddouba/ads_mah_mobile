import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/attachments/widgets/app_attachments_widget.dart';

class NotificationUpsertAddImageView extends HookConsumerWidget {
  const NotificationUpsertAddImageView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return AppAttachmentsWidget(
      label: context.localization.image,
      withPhotoCamera: true,
      withPhotoGallery: true,
      withFile: false,
      medias: [],
      isForeDeleteEnabled: true,
      onChanged: (
        List<Media> medias,
      ) {},
      isFromRemote: true,
      withCropping: false,
    );
  }
}
