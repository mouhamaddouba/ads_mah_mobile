import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../../core/values/app_dimensions.dart';
import '../../../../../../global_widgets/app_progress_widget.dart';
import '../../../../../../global_widgets/app_refresh_indicator_widget.dart';
import '../../hooks/knowledge_bases_scroll_controller_hook.dart';
import '../../providers/knowledge_base_index_provider.dart';
import '../../providers/knowledge_bases_controller_provider.dart';
import '../knowledge_base_item_widget.dart';

class KnowledgeBasesListView extends HookConsumerWidget {
  const KnowledgeBasesListView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scrollController = useScrollController();

    useKnowledgeBasesScrollController(
      scrollController: scrollController,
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
        ref
            .read(
          knowledgeBasesControllerProvider.notifier,
        )
            .refresh(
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
          Widget? widget,
        ) {
          final viewModels = ref.watch(
            knowledgeBasesControllerProvider.select(
              (value) => value.viewModels,
            ),
          );

          final isPaging = ref.watch(
            knowledgeBasesControllerProvider.select(
              (value) => value.isPaging,
            ),
          );

          final paging = ref.watch(
            knowledgeBasesControllerProvider.select(
              (value) => value.paging,
            ),
          );

          return ListView.separated(
            scrollDirection: Axis.vertical,
            padding: const EdgeInsetsDirectional.only(
              bottom: AppDimensions.marginOrPadding16,
              start: AppDimensions.marginOrPadding16,
              end: AppDimensions.marginOrPadding16,
            ),
            controller: scrollController,
            itemCount: viewModels.length + (isPaging || paging.nextPage == -1 ? 1 : 0),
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

              if (paging.nextPage == -1 && index == viewModels.length) {
                return Center(
                  child: AppTextWidget(
                    context.localization.noMoreData,
                    textColor: context.theme.textTheme.labelMedium!.color,
                  ),
                );
              }

              return ProviderScope(
                overrides: [
                  knowledgeBaseIndexProvider.overrideWithValue(
                    index,
                  ),
                ],
                child: const KnowledgeBaseItemWidget(),
              );
            },
            separatorBuilder: (
              BuildContext context,
              int index,
            ) {
              return const Gap(
                AppDimensions.marginOrPadding10,
              );
            },
          );
        },
      ),
    );
  }
}
