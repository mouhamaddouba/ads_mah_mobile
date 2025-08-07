import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/review_sheet_controller_provider.dart';

TextEditingController useReviewSheetComment({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ReviewSheetCommentHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ReviewSheetCommentHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ReviewSheetCommentHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ReviewSheetCommentHookState();
}

class _ReviewSheetCommentHookState extends HookState<TextEditingController, _ReviewSheetCommentHook> {
  late final TextEditingController _reviewSheetCommentTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _reviewSheetCommentTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _reviewSheetCommentTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _reviewSheetCommentTextEditingController;
  }

  @override
  void didUpdateHook(_ReviewSheetCommentHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _reviewSheetCommentTextEditingController.removeListener(
      listener,
    );
    _reviewSheetCommentTextEditingController.dispose();

    'reviewSheetCommentTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      reviewSheetControllerProvider.notifier,
    );
    controller.updateComment(
      value: _reviewSheetCommentTextEditingController.text,
    );
  }
}
