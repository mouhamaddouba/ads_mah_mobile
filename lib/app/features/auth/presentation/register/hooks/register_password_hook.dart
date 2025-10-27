import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterPasswordHookState();
}

class _RegisterPasswordHookState extends HookState<TextEditingController, _RegisterPasswordHook> {
  late final TextEditingController _registerPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerPasswordTextEditingController.removeListener(
      listener,
    );
    _registerPasswordTextEditingController.dispose();

    'registerPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      registerControllerProvider.notifier,
    );
    controller.updatePassword(
      password: _registerPasswordTextEditingController.text,
    );
  }
}
