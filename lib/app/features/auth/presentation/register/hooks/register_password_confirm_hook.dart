import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterPasswordConfirm({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterPasswordConfirmHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterPasswordConfirmHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterPasswordConfirmHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterPasswordConfirmHookState();
}

class _RegisterPasswordConfirmHookState extends HookState<TextEditingController, _RegisterPasswordConfirmHook> {
  late final TextEditingController _registerPasswordConfirmTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerPasswordConfirmTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerPasswordConfirmTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerPasswordConfirmTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterPasswordConfirmHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerPasswordConfirmTextEditingController.removeListener(
      listener,
    );
    _registerPasswordConfirmTextEditingController.dispose();

    'registerPasswordConfirmTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      registerControllerProvider.notifier,
    );
    controller.updatePasswordConfirm(
      passwordConfirm: _registerPasswordConfirmTextEditingController.text,
    );
  }
}
