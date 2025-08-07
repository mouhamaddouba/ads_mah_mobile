import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/product_details_controller_provider.dart';

TextEditingController useProductDetailsNote({
  required WidgetRef ref,
  required String initialText,
}) {
  return use(
    _ProductDetailsNoteHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductDetailsNoteHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductDetailsNoteHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductDetailsNoteHookState();
}

class _ProductDetailsNoteHookState extends HookState<TextEditingController, _ProductDetailsNoteHook> {
  late final TextEditingController _productDetailsNoteTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productDetailsNoteTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productDetailsNoteTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productDetailsNoteTextEditingController;
  }

  @override
  void didUpdateHook(_ProductDetailsNoteHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productDetailsNoteTextEditingController.removeListener(
      listener,
    );
    _productDetailsNoteTextEditingController.dispose();

    'productDetailsNoteTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      productDetailsControllerProvider.notifier,
    );
    controller.updateNote(
      value: _productDetailsNoteTextEditingController.text,
    );
  }
}
