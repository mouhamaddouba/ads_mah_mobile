import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/extensions/widget_extensions.dart';
import 'package:ads_mah_mobile/app/core/values/app_dimensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_no_data_found_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_progress_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_refresh_indicator_widget.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../hooks/addresses_sheet_scroll_controller_hook.dart';
import '../../providers/addresses_sheet_address_index_provider.dart';
import '../../providers/addresses_sheet_controller_provider.dart';
import '../address_widget.dart';

class AddressesSheetListView extends HookConsumerWidget {
  const AddressesSheetListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scrollController = useAddressesSheetScrollController(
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
          addressesSheetControllerProvider.notifier,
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
        builder: (
          BuildContext context,
          WidgetRef ref,
          Widget? child,
        ) {
          final viewModels = ref.watch(
            addressesSheetControllerProvider.select(
              (value) => value.viewModels,
            ),
          );

          if (viewModels.isEmpty) {
            return AppNoDataFoundWidget(
              onRefresh: () {
                final controller = ref.read(
                  addressesSheetControllerProvider.notifier,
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
            );
          }

          final isPaging = ref.watch(
            addressesSheetControllerProvider.select(
              (value) => value.isPaging,
            ),
          );

          return ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsetsDirectional.only(
              bottom: AppDimensions.marginOrPadding100,
            ),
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
                  addressesSheetIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: const AddressWidget(),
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
