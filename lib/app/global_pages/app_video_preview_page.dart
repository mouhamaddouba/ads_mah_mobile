import 'package:ads_mah_mobile/app/core/extensions/colors_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/core/values/constants/app_constants.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_video_player_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../global_widgets/app_back_widget.dart';
import 'app_base_page.dart';

class AppVideoPreviewPage extends HookConsumerWidget {
  final String path;
  final dynamic tag;

  const AppVideoPreviewPage({
    super.key,
    required this.path,
    this.tag,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    const backgroundColor = AppColors.black00;

    return AppBasePage(
      content: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Video Player
          Positioned.fill(
            child: Container(
              padding: EdgeInsets.all(
                AppDimensions.zero,
              ),
              color: backgroundColor,
              child: AppVideoPlayerWidget(
                path: path,
                height: context.height,
                autoPlayed: true,
              ),
            ),
          ),

          //  Back
          PositionedDirectional(
            start: AppDimensions.marginOrPadding16,
            top: AppDimensions.marginOrPadding40,
            child: AppBackWidget(
              backgroundColor: context.theme.colorScheme.primary.applyOpacity(
                value: AppConstants.opacity_01,
              ),
              color: AppColors.gray04,
            ),
          ),

          // // Controls
          // Positioned(
          //   bottom: AppDimensions.marginOrPadding16,
          //   left: AppDimensions.marginOrPadding16,
          //   right: AppDimensions.marginOrPadding16,
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: [
          //       // Play/Pause Button
          //       IconButton(
          //         icon: const Icon(
          //           Icons.play_arrow,
          //         ), // Change to pause icon when playing
          //         color: AppColors.white01,
          //         onPressed: () {
          //           // Toggle play/pause
          //           // Call your AppVideoPlayerWidget method to handle play/pause
          //         },
          //       ),
          //
          //       // Seek Bar
          //       Expanded(
          //         child: Slider(
          //           value: 0.0, // Update this with the current position of the video
          //           min: 0.0,
          //           max: 1.0, // Update this with the total duration of the video
          //           onChanged: (value) {
          //             // Call your AppVideoPlayerWidget method to seek to the selected position
          //           },
          //         ),
          //       ),
          //
          //       // Fullscreen Button
          //       IconButton(
          //         icon: Icon(Icons.fullscreen), // Change to fullscreen exit icon when in fullscreen
          //         color: AppColors.white01,
          //         onPressed: () {
          //           // Handle fullscreen toggle
          //         },
          //       ),
          //     ],
          //   ),
          // ),
        ],
      ),
      withAppBarHorizontalPadding: false,
      withAppBarVerticalPadding: false,
      withHorizontalPadding: false,
      overlapSystemBars: true,
    );
  }
}
