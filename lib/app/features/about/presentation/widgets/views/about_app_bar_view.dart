import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/features/settings/core/values/enums/settings_about_app_section_enum.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/values/app_dimensions.dart';
import '../../../../../global_widgets/app_text_widget.dart';
import '../../providers/about_controller_provider.dart';

class AboutAppBarView extends ConsumerWidget {
  const AboutAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final type = ref.watch(
      aboutControllerProvider.select(
        (value) => value.type,
      ),
    );

    return Row(
      children: [
        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        // Title
        Expanded(
          child: AppTextWidget(
            switch (type) {
              SettingsAboutAppSectionEnum.aboutUsText => context.localization.whoAreWe,
              SettingsAboutAppSectionEnum.termsConditionsText => context.localization.termsAndConditions,
              SettingsAboutAppSectionEnum.privacyPolicyText => context.localization.privacyPolicy,
            },
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.textTheme.headlineSmall!.color,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}