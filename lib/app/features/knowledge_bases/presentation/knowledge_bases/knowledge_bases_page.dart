import 'package:ads_mah_mobile/app/core/extensions/context_extensions.dart';
import "package:ads_mah_mobile/app/core/extensions/widget_ref_extensions.dart";
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/global_pages/app_base_page.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'knowledge_bases_content.dart';
import 'providers/knowledge_bases_controller_provider.dart';
import 'widgets/views/knowledge_bases_app_bar_view.dart';

class KnowledgeBasesPage extends ConsumerStatefulWidget {
  const KnowledgeBasesPage({
    super.key,
  });

  @override
  ConsumerState<KnowledgeBasesPage> createState() => _KnowledgeBasesPageState();
}

class _KnowledgeBasesPageState extends ConsumerState<KnowledgeBasesPage> {
  @override
  void initState() {
    super.initState();

    AppFunctionUtils.delay(
      callback: () {
        final controller = ref.read(
          knowledgeBasesControllerProvider.notifier,
        );
        controller.getAll(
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

  @override
  Widget build(
    BuildContext context,
  ) {
    return const AppBasePage(
      appBar: KnowledgeBasesAppBarView(),
      content: KnowledgeBasesContent(),
      withHorizontalPadding: false,
    );
  }
}
