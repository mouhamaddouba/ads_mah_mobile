import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_sheet/providers/users_sheet_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../global_widgets/app_no_data_found_widget.dart';
import 'widgets/view/users_sheet_list_view.dart';
import 'widgets/view/users_sheet_search_field_view.dart';

class UsersSheetContent extends StatelessWidget {
  const UsersSheetContent({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Search
        UsersSheetSearchFieldView(),

        // Space
        Gap(
          AppDimensions.marginOrPadding16,
        ),

        // Users
        Consumer(
          builder: (
            BuildContext context,
            WidgetRef ref,
            Widget? widget,
          ) {
            final isLoading = ref.watch(
              usersSheetControllerProvider.select(
                (value) => value.isLoading,
              ),
            );

            final isPaging = ref.watch(
              usersSheetControllerProvider.select(
                (value) => value.isPaging,
              ),
            );

            if (!isPaging && isLoading) {
              return const Expanded(
                child: Center(
                  child: AppProgressWidget(),
                ),
              );
            }

            final viewModels = ref.watch(
              usersSheetControllerProvider.select(
                (value) => value.viewModels,
              ),
            );

            return Expanded(
              child: Column(
                children: [
                  if (viewModels.isEmpty)
                    AppNoDataFoundWidget(
                      onRefresh: () {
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
                                context.pop();
                              },
                            );
                          },
                        );
                      },
                    ),

                  // List view
                  if (viewModels.isNotEmpty)
                    Expanded(
                      child: UsersSheetListView().addMargin(
                        bottom: AppDimensions.marginOrPadding16,
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
