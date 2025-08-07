import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/providers/forgot_password_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useForgotPasswordPhoneNumberOrEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordPhoneNumberOrEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordPhoneNumberOrEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordPhoneNumberOrEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordPhoneNumberOrEmailHookState();
}

class _ForgotPasswordPhoneNumberOrEmailHookState extends HookState<TextEditingController, _ForgotPasswordPhoneNumberOrEmailHook> {
  late final TextEditingController _loginPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _loginPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _loginPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _loginPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordPhoneNumberOrEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _loginPasswordTextEditingController.removeListener(
      listener,
    );
    _loginPasswordTextEditingController.dispose();

    'loginPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updatePhoneNumberOrEmail(
          phoneNumberOrEmail: _loginPasswordTextEditingController.text,
        );
  }
}
