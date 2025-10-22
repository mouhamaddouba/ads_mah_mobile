import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/forgot_password_controller_provider.dart';

TextEditingController useForgotPasswordNewPasswordConfirm({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordNewPasswordConfirmHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordNewPasswordConfirmHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordNewPasswordConfirmHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordNewPasswordConfirmNewHookState();
}

class _ForgotPasswordNewPasswordConfirmNewHookState extends HookState<TextEditingController, _ForgotPasswordNewPasswordConfirmHook> {
  late final TextEditingController _forgotPasswordNewPasswordConfirmTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordNewPasswordConfirmTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordNewPasswordConfirmTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordNewPasswordConfirmTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordNewPasswordConfirmHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordNewPasswordConfirmTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordNewPasswordConfirmTextEditingController.dispose();

    'forgotPasswordNewPasswordConfirmTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updateNewPasswordConfirm(
          newPasswordConfirm: _forgotPasswordNewPasswordConfirmTextEditingController.text,
        );
  }
}