import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/forgot_password_controller_provider.dart';

TextEditingController useForgotPasswordNewPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordNewPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordNewPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordNewPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordNewPasswordNewHookState();
}

class _ForgotPasswordNewPasswordNewHookState extends HookState<TextEditingController, _ForgotPasswordNewPasswordHook> {
  late final TextEditingController _forgotPasswordNewPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordNewPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordNewPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordNewPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordNewPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordNewPasswordTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordNewPasswordTextEditingController.dispose();

    'forgotPasswordNewPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updateNewPassword(
          newPassword: _forgotPasswordNewPasswordTextEditingController.text,
        );
  }
}