import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/forgot_password_controller_provider.dart';

TextEditingController useForgotPasswordPinCode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordPinCodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordPinCodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordPinCodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordPinCodeHookState();
}

class _ForgotPasswordPinCodeHookState extends HookState<TextEditingController, _ForgotPasswordPinCodeHook> {
  late final TextEditingController _forgotPasswordPinCodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordPinCodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordPinCodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordPinCodeTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordPinCodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordPinCodeTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordPinCodeTextEditingController.dispose();

    'forgotPasswordPinCodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updatePinCode(
          pinCode: _forgotPasswordPinCodeTextEditingController.text,
        );
  }
}
