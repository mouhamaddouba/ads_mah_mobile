import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/reset_password_controller_provider.dart';

TextEditingController useResetPasswordNewPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ResetPasswordNewPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ResetPasswordNewPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ResetPasswordNewPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ResetPasswordNewPasswordHookState();
}

class _ResetPasswordNewPasswordHookState extends HookState<TextEditingController, _ResetPasswordNewPasswordHook> {
  late final TextEditingController _resetPasswordNewPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _resetPasswordNewPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _resetPasswordNewPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _resetPasswordNewPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_ResetPasswordNewPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _resetPasswordNewPasswordTextEditingController.removeListener(
      listener,
    );
    _resetPasswordNewPasswordTextEditingController.dispose();

    'resetPasswordNewPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          resetPasswordControllerProvider.notifier,
        )
        .updateNewPassword(
          newPassword: _resetPasswordNewPasswordTextEditingController.text,
        );
  }
}
