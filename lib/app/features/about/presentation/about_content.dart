import 'package:ads_mah_mobile/app/core/themes/providers/is_dark_mode_provider.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_logo_version_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../global_widgets/app_text_widget.dart';
import 'widgets/views/about_html_view.dart';
import 'widgets/views/about_novers_logo_view.dart';

class AboutContent extends StatelessWidget {
  const AboutContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo
          Consumer(
            builder: (
              BuildContext context,
              WidgetRef ref,
              Widget? child,
            ) {
              final isDarkMode = ref.read(
                isDarkModeProvider,
              );

              return Center(
                child: AppLogoVersionWidget(
                  withVersion: true,
                ),
              );
            },
          ),

          // Space
          Gap(
            AppDimensions.height30,
          ),

          // Html
          AboutHtmlView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding40,
          ),

          // Novers logo
          const AboutNoversLogoView(),

          // Space
          const Gap(
            AppDimensions.marginOrPadding40,
          ),

          // Text
          AppTextWidget(
            'text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text text ',
            fontSize: AppDimensions.fontSize20,
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding16,
          ),
        ],
      ),
    );
  }
}