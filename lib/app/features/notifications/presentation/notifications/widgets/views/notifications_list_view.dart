import 'package:ads_mah_mobile/app/core/motion/app_settle_in.dart';
import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/nullable_iterable_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/notification_widget_view_model_provider.dart';
import '../notification_widget.dart';

class NotificationsListView extends HookConsumerWidget {
  const NotificationsListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final viewModels = ref.watch(
      notificationsControllerProvider.select(
        (value) => value.viewModels,
      ),
    );

    if (viewModels.isNullOrEmpty) {
      return AppNoDataFoundWidget(
        onRefresh: () {
          final controller = ref.read(
            notificationsControllerProvider.notifier,
          );
          controller.refresh(
            onFailure: (
              String message,
              DialogTypeEnum dialogTypeEnum,
            ) async {
              await context.showAlertDialog<void>(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
            },
          );
        },
      );
    }

    // final scrollController = useScrollController();

    // useNotificationsScrollController(
    //   ref: ref,
    //   onError: (
    //     String message,
    //     DialogTypeEnum dialogTypeEnum,
    //   ) async {
    //     await context.showAlertDialog<void>(
    //       message: message,
    //       dialogTypeEnum: dialogTypeEnum,
    //       onOk: () {
    //         context.pop();
    //       },
    //     );
    //   },
    // );

    // final isPaging = ref.watch(
    //   notificationsControllerProvider.select(
    //     (value) => value.isPaging,
    //   ),
    // );
    //
    // final paging = ref.watch(
    //   notificationsControllerProvider.select(
    //     (value) => value.paging,
    //   ),
    // );

    return
        // AppRefreshIndicatorWidget(
        // onRefresh: () async {
        //   final controller = ref.read(
        //     notificationsControllerProvider.notifier,
        //   );
        //   controller.refresh(
        //     onFailure: (
        //       String message,
        //       DialogTypeEnum dialogTypeEnum,
        //     ) async {
        //       await context.showAlertDialog<void>(
        //         message: message,
        //         dialogTypeEnum: dialogTypeEnum,
        //         onOk: () {
        //           context.pop();
        //         },
        //       );
        //     },
        //   );
        // },
        // child:
        ListView.separated(
      padding: const EdgeInsetsDirectional.only(
        bottom: AppDimensions.marginOrPadding16,
        start: AppDimensions.marginOrPadding16,
        end: AppDimensions.marginOrPadding16,
      ),
      scrollDirection: Axis.vertical,
      shrinkWrap: true,
      // controller: scrollController,
      // itemCount: viewModels.length + (isPaging || paging.nextPage == -1 ? 1 : 0),
      itemCount: viewModels.length,
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      itemBuilder: (
        BuildContext context,
        int index,
      ) {
        // if (isPaging && index == viewModels.length) {
        //   return const Center(
        //     child: Padding(
        //       padding: EdgeInsetsDirectional.only(
        //         top: AppDimensions.marginOrPadding10,
        //       ),
        //       child: AppProgressWidget(),
        //     ),
        //   );
        // }

        // if (paging.nextPage == -1 && index == viewModels.length) {
        //   return Center(
        //     child: AppTextWidget(
        //       context.localization.noMoreData,
        //       textColor: context.theme.textTheme.labelMedium!.color,
        //     ),
        //   );
        // }

        final viewModel = viewModels[index];

        return ProviderScope(
          overrides: [
            // notificationIndexProvider.overrideWithValue(
            //   index,
            // ),
            notificationWidgetViewModelProvider.overrideWithValue(
              viewModel,
            ),
          ],
          child: AppSettleIn(
            index: index,
            offsetY: 26,
            child: const NotificationWidget(),
          ),
        );
      },
      separatorBuilder: (
        BuildContext context,
        int index,
      ) {
        return const Gap(
          AppDimensions.marginOrPadding12,
        );
      },
      // ),
    );
  }
}