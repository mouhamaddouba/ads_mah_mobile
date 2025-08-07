import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_logo_version_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/splash_controller_provider.dart';

class SplashContent extends ConsumerWidget {
  const SplashContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Spacer
          const Spacer(),

          // Logo
          Align(
            alignment: AlignmentDirectional.center,
            child: AppLogoVersionWidget(
              color: AppColors.white01,
            ),
          ),

          // Spacer
          const Spacer(),

          // Progress
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final isLoading = ref.watch(
                splashControllerProvider.select(
                  (value) => value.isLoading,
                ),
              );

              if (!isLoading) {
                return const SizedBox.shrink();
              }

              return AppProgressWidget(
                color: AppColors.white01,
              );
            },
          ),

          // Space
          const SizedBox(
            height: AppDimensions.marginOrPadding16,
          ),

          // Spacer
          const Spacer(),
        ],
      ),
    );
  }
}
