import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/reset_password_controller_provider.dart';

TextEditingController useResetPasswordConfirmationCode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ResetPasswordConfirmationCodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ResetPasswordConfirmationCodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ResetPasswordConfirmationCodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ResetPasswordConfirmationCodeHookState();
}

class _ResetPasswordConfirmationCodeHookState extends HookState<TextEditingController, _ResetPasswordConfirmationCodeHook> {
  late final TextEditingController _resetPasswordConfirmationCodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _resetPasswordConfirmationCodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _resetPasswordConfirmationCodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _resetPasswordConfirmationCodeTextEditingController;
  }

  @override
  void didUpdateHook(_ResetPasswordConfirmationCodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _resetPasswordConfirmationCodeTextEditingController.removeListener(
      listener,
    );
    _resetPasswordConfirmationCodeTextEditingController.dispose();

    'resetPasswordConfirmationCodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          resetPasswordControllerProvider.notifier,
        )
        .updateConfirmationCode(
          confirmationCode: _resetPasswordConfirmationCodeTextEditingController.text,
        );
  }
}
