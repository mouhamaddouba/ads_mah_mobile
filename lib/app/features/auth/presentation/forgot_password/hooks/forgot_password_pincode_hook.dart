import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/forgot_password_controller_provider.dart';

TextEditingController useForgotPasswordPincode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordPincodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordPincodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordPincodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordPincodeHookState();
}

class _ForgotPasswordPincodeHookState extends HookState<TextEditingController, _ForgotPasswordPincodeHook> {
  late final TextEditingController _forgotPasswordPincodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordPincodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordPincodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordPincodeTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordPincodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordPincodeTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordPincodeTextEditingController.dispose();

    'forgotPasswordPincodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updatePincode(
          pincode: _forgotPasswordPincodeTextEditingController.text,
        );
  }
}