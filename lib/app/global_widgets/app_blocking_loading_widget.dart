import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../core/values/app_colors.dart';
import '../core/values/app_dimensions.dart';
import '../core/values/constants/app_constants.dart';
import 'app_progress_widget.dart';
import 'app_text_widget.dart';

final appBlockingLoadingStateProvider = StateProvider<AppBlockingLoadingState>(
  (ref) {
    return AppBlockingLoadingState(
      isLoading: false,
      title: null,
      description: null,
    );
  },
);

class AppBlockingLoadingState {
  final bool isLoading;
  final String? title;
  final String? description;

  AppBlockingLoadingState({
    required this.isLoading,
    this.title,
    this.description,
  });
}

class AppBlockingLoadingWidget extends StatelessWidget {
  // Page content
  final Widget? content;
  final Color overlayColor;
  final double overlayColorOpacity;
  final Color? textColor;
  final Color? backgroundColorContent;
  final Color? spinColor;
  final double fontSize;

  const AppBlockingLoadingWidget({
    super.key,
    required this.content,
    this.overlayColor = AppColors.black00,
    this.backgroundColorContent,
    this.overlayColorOpacity = AppConstants.opacity_06,
    this.textColor,
    this.spinColor,
    this.fontSize = AppDimensions.fontSize18,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    // 'AppBlockingLoadingWidget build'.log();

    return Material(
      child: Stack(
        children: [
          // Page content
          Container(
            color: backgroundColorContent,
            child: content ?? const SizedBox.shrink(),
          ),

          // Overlay
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              // 'AppBlockingLoadingWidget overlay consumer build'.log();

              final appBlockingLoadingState = ref.watch(
                appBlockingLoadingStateProvider,
              );

              if (!appBlockingLoadingState.isLoading) {
                return const SizedBox.shrink();
              }

              return Container(
                width: double.infinity,
                height: double.infinity,
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: AppDimensions.marginOrPadding16,
                ),
                decoration: BoxDecoration(
                  color: Color.fromRGBO(
                    overlayColor.red,
                    overlayColor.green,
                    overlayColor.blue,
                    overlayColorOpacity,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ProgressBar
                    AppProgressWidget(
                      color: spinColor ?? AppColors.white01,
                    ),

                    const SizedBox(
                      height: AppDimensions.marginOrPadding16,
                    ),

                    // Title text
                    AppTextWidget(
                      appBlockingLoadingState.title ?? context.localization.pleaseWait,
                      fontWeight: FontWeight.bold,
                      textColor: textColor ?? AppColors.white01,
                      fontSize: fontSize,
                      textAlign: TextAlign.center,
                      // Testing purposes
                      // onTap: () {
                      //   ref
                      //       .read(
                      //         appBlockingLoadingStateProvider.notifier,
                      //       )
                      //       .state = AppBlockingLoadingState(
                      //     isLoading: false,
                      //   );
                      // },
                    ),

                    if (appBlockingLoadingState.description != null)
                      const SizedBox(
                        height: AppDimensions.marginOrPadding16,
                      ),

                    // Description text
                    if (appBlockingLoadingState.description != null)
                      AppTextWidget(
                        appBlockingLoadingState.description!,
                        textColor: textColor ?? AppColors.white01,
                        fontSize: fontSize,
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
