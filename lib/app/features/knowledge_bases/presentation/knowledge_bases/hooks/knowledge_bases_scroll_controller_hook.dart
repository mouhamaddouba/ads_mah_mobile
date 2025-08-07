import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/knowledge_bases_controller_provider.dart';

void useKnowledgeBasesScrollController({
  required ScrollController scrollController,
  required WidgetRef ref,
  required Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onError,
}) {
  use(
    _KnowledgeBasesScrollControllerHook(
      scrollController: scrollController,
      ref: ref,
      onFailure: onError,
    ),
  );
}

class _KnowledgeBasesScrollControllerHook extends Hook<void> {
  final ScrollController scrollController;
  final WidgetRef ref;
  final Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onFailure;

  const _KnowledgeBasesScrollControllerHook({
    required this.scrollController,
    required this.ref,
    required this.onFailure,
  });

  @override
  HookState<void, Hook<void>> createState() => _KnowledgeBasesScrollControllerHookState();
}

class _KnowledgeBasesScrollControllerHookState extends HookState<void, _KnowledgeBasesScrollControllerHook> {
  @override
  void initHook() {
    super.initHook();

    useEffect(
      () {
        hook.scrollController.addListener(
          () {
            if (hook.scrollController.position.pixels == hook.scrollController.position.maxScrollExtent) {
              hook.ref
                  .read(
                    knowledgeBasesControllerProvider.notifier,
                  )
                  .getPage(
                    onFailure: hook.onFailure,
                  );
            }
          },
        );

        return () {
          'KnowledgeBasesScrollControllerHook dispose'.log();
        };
      },
    );
  }

  @override
  void build(BuildContext context) {}

  @override
  void didUpdateHook(_KnowledgeBasesScrollControllerHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    super.dispose();
  }
}
