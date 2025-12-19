import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/skeletonizer/app_skeletonizer_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UserInfoDetailsAppBarView extends ConsumerWidget {
  const UserInfoDetailsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final isLoading = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isLoading,
      ),
    );

    final isFailedLoading = ref.watch(
      userInfoDetailsControllerProvider.select(
        (value) => value.isFailedLoading,
      ),
    );

    final username = ref.read(
      userInfoDetailsControllerProvider.select(
        (value) => value.user.username,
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
        AppSkeletonizerWidget(
          isLoading: isLoading,
          child: AppTextWidget(
            isFailedLoading
                ? context.localization.userDetails
                : username ?? context.localization.userDetails,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            // textColor: context.theme.textTheme.headlineSmall!.color,
            // textColor: context.theme.colorScheme.primary,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),

        // Breadcrumb nav
        // Expanded(
        //   // Profile
        //   child: AppTextWidget(
        //     '${context.localization.profile} / ',
        //     textAlign: TextAlign.start,
        //     fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
        //     textColor: context.theme.textTheme.headlineSmall!.color,
        //     fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
        //     maxLines: 1,
        //     onTap: () {
        //       // context.settingsToProfile();
        //     },
        //     children: [
        //       // Settings
        //       AppTextWidget(
        //         context.localization.settings,
        //         textAlign: TextAlign.start,
        //         fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
        //         // textColor: context.theme.textTheme.headlineSmall!.color,
        //         textColor: context.theme.colorScheme.primary,
        //         fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
        //         maxLines: 1,
        //         onTap: () {},
        //       ),
        //     ],
        //   ),
        // ),
      ],
    );
  }
}