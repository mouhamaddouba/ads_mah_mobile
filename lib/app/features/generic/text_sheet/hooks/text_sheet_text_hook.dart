import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/text_sheet_controller_provider.dart';

TextEditingController useTextSheetText({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _TextSheetHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _TextSheetHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _TextSheetHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _TextSheetHookState();
}

class _TextSheetHookState extends HookState<TextEditingController, _TextSheetHook> {
  late final TextEditingController _textSheetTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _textSheetTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _textSheetTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _textSheetTextEditingController;
  }

  @override
  void didUpdateHook(_TextSheetHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _textSheetTextEditingController.removeListener(
      listener,
    );
    _textSheetTextEditingController.dispose();

    'textSheetTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      textSheetControllerProvider.notifier,
    );
    controller.updateText(
      value: _textSheetTextEditingController.text,
    );
  }
}
