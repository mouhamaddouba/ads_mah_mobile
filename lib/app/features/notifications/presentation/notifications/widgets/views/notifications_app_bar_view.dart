import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_back_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class NotificationsAppBarView extends ConsumerWidget {
  const NotificationsAppBarView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    return Row(
      children: [
        // Back
        const AppBackWidget(),

        // Space
        const Gap(
          AppDimensions.marginOrPadding10,
        ),

        Expanded(
          // Title
          child: AppTextWidget(
            context.localization.notifications,
            textAlign: TextAlign.start,
            fontSize: context.theme.textTheme.headlineSmall!.fontSize!,
            textColor: context.theme.colorScheme.primary,
            fontWeight: context.theme.textTheme.headlineSmall!.fontWeight!,
            maxLines: 1,
          ),
        ),

        // const ProfileEditView(),
      ],
    );

    // final isDarkMode = ref.watch(
    //   isDarkModeProvider,
    // );
    //
    // return AppSearchBarWidget(
    //   title: context.localization.notifications,
    //   onSearch: (
    //     String? text,
    //   ) {
    //     final controller = ref.read(
    //       notificationsControllerProvider.notifier,
    //     );
    //     controller.search(
    //       searchText: text ?? '',
    //       onFailure: (
    //         String message,
    //         DialogTypeEnum dialogTypeEnum,
    //       ) async {
    //         await context.showAlertDialog(
    //           message: message,
    //           dialogTypeEnum: dialogTypeEnum,
    //         );
    //       },
    //     );
    //   },
    //   // suffixAppBar: AppRippleWidget(
    //   //   onTap: () {
    //   //     context.notificationsToNotificationUpsert(
    //   //       id: '',
    //   //     );
    //   //   },
    //   //   child: Ink(
    //   //     decoration: BoxDecoration(
    //   //       color: context.theme.scaffoldBackgroundColor,
    //   //       borderRadius: BorderRadius.circular(
    //   //         AppDimensions.radius08,
    //   //       ),
    //   //     ),
    //   //     height: AppDimensions.height40,
    //   //     width: AppDimensions.width40,
    //   //     child: AppIconWidget(
    //   //       iconData: Icons.add,
    //   //       color: context.theme.colorScheme.primary,
    //   //     ),
    //   //   ),
    //   // ),
    // );
  }
}