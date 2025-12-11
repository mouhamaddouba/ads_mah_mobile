import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/complaints_controller_provider.dart';

TextEditingController useComplaintsText({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ComplaintsTextHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ComplaintsTextHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ComplaintsTextHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _ComplaintsTextHookState();
}

class _ComplaintsTextHookState extends HookState<TextEditingController, _ComplaintsTextHook> {
  late final TextEditingController _complaintsTextTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _complaintsTextTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _complaintsTextTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _complaintsTextTextEditingController;
  }

  @override
  void didUpdateHook(_ComplaintsTextHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _complaintsTextTextEditingController.removeListener(
      listener,
    );
    _complaintsTextTextEditingController.dispose();

    'complaintsTextTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      complaintsControllerProvider.notifier,
    );
    controller.updateText(
      text: _complaintsTextTextEditingController.text,
    );
  }
}