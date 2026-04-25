import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/users_sheet_scroll_controller_hook.dart';
import '../../providers/users_sheet_controller_provider.dart';
import '../../providers/users_sheet_user_index_provider.dart';
import '../user_widget.dart';

class UsersSheetListView extends HookConsumerWidget {
  const UsersSheetListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scrollController = useUsersSheetScrollController(
      ref: ref,
      onError: (
        String message,
        DialogTypeEnum dialogTypeEnum,
      ) async {
        await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
      },
    );

    return AppRefreshIndicatorWidget(
      onRefresh: () async {
        final controller = ref.read(
          usersSheetControllerProvider.notifier,
        );

        controller.refresh(
          onFailure: (
            String message,
            DialogTypeEnum dialogTypeEnum,
          ) async {
            await context.showAlertDialog(
              message: message,
              dialogTypeEnum: dialogTypeEnum,
              onOk: () {
                ref.router.pop();
              },
            );
          },
        );
      },
      child: Consumer(
        builder: (context, ref, child) {
          final viewModels = ref.watch(
            usersSheetControllerProvider.select(
              (value) => value.viewModels,
            ),
          );

          final isPaging = ref.watch(
            usersSheetControllerProvider.select(
              (value) => value.isPaging,
            ),
          );

          return ListView.separated(
            scrollDirection: Axis.vertical,
            shrinkWrap: true,

            controller: scrollController,
            itemCount: viewModels.length,
            // itemCount: viewModels.length + (isPaging || paging.nextPage == -1 ? 1 : 0),
            physics: const AlwaysScrollableScrollPhysics(),
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
              if (isPaging && index == viewModels.length) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: AppDimensions.marginOrPadding10,
                    ),
                    child: AppProgressWidget(),
                  ),
                );
              }

              // if (paging.nextPage == -1 && index == viewModels.length) {
              //   return Center(
              //     child: AppTextWidget(
              //       context.localization.noMoreData,
              //       textColor: context.theme.textTheme.labelMedium!.color,
              //     ),
              //   );
              // }

              return ProviderScope(
                overrides: [
                  usersSheetUserIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: const UserWidget(),
              );
            },
            separatorBuilder: (
              BuildContext context,
              int index,
            ) {
              return Gap(
                AppDimensions.marginOrPadding10,
              );
            },
          );
        },
      ),
    );
  }
}
