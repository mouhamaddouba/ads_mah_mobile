import 'package:ads_mah_mobile/app/core/utils/media/app_file_utils.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_urls.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:ads_mah_mobile/app/routing/app_router_utils.dart';

import '../constants/enums/attachment_extension_enum.dart';
import '../constants/enums/attachment_type_enum.dart';

abstract class AttachmentsUtils {
  static AttachmentExtensionEnum getExtension({
    required Media media,
  }) {
    final extension = media.url.extension.toLowerCase();

    return AttachmentExtensionEnum.fromExtension(
      extension,
    );
  }

  static AttachmentTypeEnum getType({
    required Media media,
  }) {
    final extension = getExtension(
      media: media,
    );

    return AttachmentTypeEnum.fromType(
      extension,
    );
  }

  static void preview({
    required Media media,
    required String title,
    required bool isFromRemote,
  }) {
    final mediaType = getType(
      media: media,
    );

    if (mediaType.key == AttachmentTypeEnum.image.key) {
      AppRouterUtils.router.pushNamed(
        AppRouterEnum.imagePreview.name,
        extra: {
          AppRouterKeys.path: media.url.toResourcesUploadsUrl,
        },
      );

      return;
    }

    if (mediaType.key == AttachmentTypeEnum.video.key) {
      AppRouterUtils.router.pushNamed(
        AppRouterEnum.videoPlayer.name,
        extra: {
          AppRouterKeys.path: media.url.toResourcesUploadsUrl,
          AppRouterKeys.heroTag: null,
        },
      );

      return;
    }

    // if (mediaType.key == AttachmentTypeEnum.audio.key) {
    //   AppRouterUtils.router.pushNamed(
    //     AppRouterEnum.audioPreview.name,
    //   );
    //
    //   return;
    // }

    // TODO: Discuss doc, ppt, etc....
    if (mediaType.key == AttachmentTypeEnum.document.key) {
      AppRouterUtils.router.pushNamed(
        AppRouterEnum.pdfViewer.name,
        extra: {
          AppRouterKeys.media: media,
          AppRouterKeys.title: title,
          AppRouterKeys.initPage: 0,
          AppRouterKeys.isFromRemote: isFromRemote,
        },
      );

      return;
    }
  }
}
