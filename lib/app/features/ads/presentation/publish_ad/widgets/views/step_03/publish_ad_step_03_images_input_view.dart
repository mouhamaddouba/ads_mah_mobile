import 'package:ads_mah_mobile/app/global_widgets/attachments/widgets/app_custom_attachments_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../domain/entities/ad_image.dart';
import '../../../providers/publish_ad_controller_provider.dart';

class PublishAdStep03ImagesInputView extends ConsumerWidget {
  const PublishAdStep03ImagesInputView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final images = ref.watch(
      publishAdControllerProvider.select(
        (value) => value.ad.images!,
      ),
    );

    return AppCustomAttachmentsWidget(
      initialImages: images
          .map(
            (
              AdImage adImage,
            ) =>
                adImage.file!, // maybe needs handling later on editing
          )
          .toList(),
      onChanged: (
        List<XFile> images,
      ) {
        final controller = ref.read(
          publishAdControllerProvider.notifier,
        );
        final ad = ref.read(
          publishAdControllerProvider.select(
            (value) => value.ad,
          ),
        );
        controller.updateAd(
          ad: ad.copyWith(
            images: images
                .map(
                  (
                    XFile file,
                  ) =>
                      AdImage(
                    file: file,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}