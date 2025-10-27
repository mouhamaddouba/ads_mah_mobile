import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/verification_controller_provider.dart';

TextEditingController useVerificationPinCode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _VerificationPinCodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _VerificationPinCodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _VerificationPinCodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _VerificationPinCodeHookState();
}

class _VerificationPinCodeHookState extends HookState<TextEditingController, _VerificationPinCodeHook> {
  late final TextEditingController _pinCodeVerificationPinCodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _pinCodeVerificationPinCodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _pinCodeVerificationPinCodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _pinCodeVerificationPinCodeTextEditingController;
  }

  @override
  void didUpdateHook(_VerificationPinCodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _pinCodeVerificationPinCodeTextEditingController.removeListener(
      listener,
    );
    _pinCodeVerificationPinCodeTextEditingController.dispose();

    'pinCodeVerificationPinCodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          verificationControllerProvider.notifier,
        )
        .updatePinCode(
          pinCode: _pinCodeVerificationPinCodeTextEditingController.text,
        );
  }
}