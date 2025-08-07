import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/reset_password_controller_provider.dart';

TextEditingController useResetPasswordConfirmPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ResetPasswordConfirmPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ResetPasswordConfirmPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ResetPasswordConfirmPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ResetPasswordConfirmPasswordHookState();
}

class _ResetPasswordConfirmPasswordHookState extends HookState<TextEditingController, _ResetPasswordConfirmPasswordHook> {
  late final TextEditingController _resetPasswordConfirmPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _resetPasswordConfirmPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _resetPasswordConfirmPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _resetPasswordConfirmPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_ResetPasswordConfirmPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _resetPasswordConfirmPasswordTextEditingController.removeListener(
      listener,
    );
    _resetPasswordConfirmPasswordTextEditingController.dispose();

    'resetPasswordConfirmPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          resetPasswordControllerProvider.notifier,
        )
        .updateConfirmPassword(
          confirmPassword: _resetPasswordConfirmPasswordTextEditingController.text,
        );
  }
}
