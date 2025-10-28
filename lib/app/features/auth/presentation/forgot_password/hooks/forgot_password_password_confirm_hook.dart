import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/forgot_password_controller_provider.dart';

TextEditingController useForgotPasswordPasswordConfirm({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordPasswordConfirmHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordPasswordConfirmHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordPasswordConfirmHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordPasswordConfirmHookState();
}

class _ForgotPasswordPasswordConfirmHookState extends HookState<TextEditingController, _ForgotPasswordPasswordConfirmHook> {
  late final TextEditingController _forgotPasswordPasswordConfirmTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordPasswordConfirmTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordPasswordConfirmTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordPasswordConfirmTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordPasswordConfirmHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordPasswordConfirmTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordPasswordConfirmTextEditingController.dispose();

    'forgotPasswordPasswordConfirmTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updatePasswordConfirm(
          passwordConfirm: _forgotPasswordPasswordConfirmTextEditingController.text,
        );
  }
}