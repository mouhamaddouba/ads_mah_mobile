import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/medias/domain/entities/media.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_percent_indicator_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../download_manager_controller.dart';
import '../providers/download_manager_controller_provider.dart';

class DownloadInfoWidget extends ConsumerWidget {
  final Media media;
  final void Function()? onPause;
  final double size;

  const DownloadInfoWidget({
    super.key,
    required this.media,
    this.onPause,
    this.size = AppDimensions.spinSize26,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final downloadsInfoMap = ref.watch(
      downloadManagerControllerProvider.select(
        (value) => value.downloadsInfoMap,
      ),
    );

    final downloadInfo = downloadsInfoMap[media.id];

    if (downloadInfo == null || downloadInfo.isEmpty) {
      return AppProgressWidget(
        size: size,
        lineWidth: AppDimensions.thickness02,
      );
    }

    if (downloadInfo.sent == downloadInfo.total && downloadInfo.isCompleted) {
      return const SizedBox.shrink();
    }

    return AppRippleWidget(
      onTap: () {
        final controller = ref.read(
          downloadManagerControllerProvider.notifier,
        );

        controller.pauseDownload(
          mediaId: media.id,
          cancelToken: DownloadManagerController.cancellationTokens[media.id],
          onPause: onPause,
        );
      },
      child: AppPercentIndicatorWidget(
        percent: downloadInfo.percent.toDouble(),
        radius: size / 2,
      ),
    );
  }
}
