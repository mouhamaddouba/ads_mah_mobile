import 'package:ads_mah_mobile/app/core/env/env_configs.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_ripple_widget.dart';
import 'package:ads_mah_mobile/app/routing/app_router_keys.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:video_player/video_player.dart';

class AppVideoPlayerWidget extends ConsumerStatefulWidget {
  final String path;
  final double? height;
  final bool disablePreview;
  final bool autoPlayed;

  const AppVideoPlayerWidget({
    super.key,
    required this.path,
    this.height,
    this.disablePreview = true,
    this.autoPlayed = false,
  });

  @override
  ConsumerState<AppVideoPlayerWidget> createState() => _AppVideoPlayerWidgetState();
}

class _AppVideoPlayerWidgetState extends ConsumerState<AppVideoPlayerWidget> {
  late VideoPlayerController _videoPlayerController;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    _videoPlayerController = VideoPlayerController.networkUrl(
      Uri.parse(
        widget.path,
      ),
      httpHeaders: {
        EnvConfigs.headerApplicationKey: EnvConfigs.headerApplicationValue,
      },
    );

    _initializeVideoPlayerFuture = _videoPlayerController.initialize();

    _videoPlayerController.setLooping(
      true,
    );

    _videoPlayerController.setVolume(
      1.0,
    );

    if (widget.autoPlayed) {
      _videoPlayerController.play();
    }

    super.initState();
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final heroTag = UniqueKey();

    return AppRippleWidget(
      onTap: () {
        if (!widget.disablePreview) {
          context.pushNamed(
            AppRouterEnum.videoPlayer.name,
            extra: {
              AppRouterKeys.path: widget.path,
              AppRouterKeys.heroTag: heroTag,
            },
          );
        }
      },
      borderRadius: const BorderRadius.all(
        Radius.circular(
          AppDimensions.radius05,
        ),
      ),
      child: Hero(
        tag: heroTag,
        child: ClipRRect(
          borderRadius: const BorderRadiusDirectional.all(
            Radius.circular(
              AppDimensions.radius05,
            ),
          ),
          child: FutureBuilder(
            future: _initializeVideoPlayerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                final aspectRatio = _videoPlayerController.value.aspectRatio;
                final height = widget.height;
                final width = aspectRatio * (height ?? AppDimensions.height200);

                return Container(
                  width: double.infinity,
                  color: context.theme.scaffoldBackgroundColor,
                  height: height,
                  child: Center(
                    child: SizedBox(
                      height: height,
                      width: width,
                      child: AspectRatio(
                        aspectRatio: aspectRatio,
                        child: VideoPlayer(
                          _videoPlayerController,
                        ),
                      ),
                    ),
                  ),
                );
              } else {
                return Container(
                  height: AppDimensions.height200,
                  color: context.theme.scaffoldBackgroundColor,
                  child: const Center(
                    child: AppProgressWidget(),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
