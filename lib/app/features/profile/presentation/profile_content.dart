import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_colors.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/profile/presentation/widgets/profile_section_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'providers/profile_controller_provider.dart';
import 'widgets/views/info/general/profile_general_info_view.dart';
import 'widgets/views/profile_submit_view.dart';

class ProfileContent extends ConsumerWidget {
  const ProfileContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final user = ref.watch(
      profileControllerProvider.select(
        (value) => value.user,
      ),
    );

    return Scaffold(
      backgroundColor: context.backgroundForSplashAndAuthPages,
      body: ListView(
        padding: EdgeInsetsDirectional.all(
          AppDimensions.marginOrPadding24,
        ),
        children: [
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          ProfileSectionCardWidget(
            icon: Icons.shield_outlined,
            title: 'الإعلانات المبوبة',
            subTitle: 'إدارة إعلاناتي المبوبة المنشورة',
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          ProfileSectionCardWidget(
            icon: Icons.shield_outlined,
            title: 'الإعلانات المبوبة',
            subTitle: 'إدارة إعلاناتي المبوبة المنشورة',
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          ProfileSectionCardWidget(
            icon: Icons.shield_outlined,
            title: 'الإعلانات المبوبة',
            subTitle: 'إدارة إعلاناتي المبوبة المنشورة',
          ),

          // Space
          const Gap(
            AppDimensions.marginOrPadding24,
          ),

          ProfileSectionCardWidget(
            icon: Icons.shield_outlined,
            title: 'الإعلانات المبوبة',
            subTitle: 'إدارة إعلاناتي المبوبة المنشورة',
          ),
        ],

        // SingleChildScrollView:
        // child: Column(
        //   children: [
        // General info
        // if (user != null) ProfileGeneralInfoView(),

        // Space
        // if (user != null)
        //   Gap(
        //     AppDimensions.marginOrPadding16,
        //   ),
        // Space

        // ],
        // ),
      ),
    );
  }
}