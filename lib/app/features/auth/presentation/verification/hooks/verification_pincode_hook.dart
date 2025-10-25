import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/verification_controller_provider.dart';

TextEditingController useVerificationPincode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _VerificationPincodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _VerificationPincodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _VerificationPincodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _VerificationPincodeHookState();
}

class _VerificationPincodeHookState extends HookState<TextEditingController, _VerificationPincodeHook> {
  late final TextEditingController _pincodeVerificationPincodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _pincodeVerificationPincodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _pincodeVerificationPincodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _pincodeVerificationPincodeTextEditingController;
  }

  @override
  void didUpdateHook(_VerificationPincodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _pincodeVerificationPincodeTextEditingController.removeListener(
      listener,
    );
    _pincodeVerificationPincodeTextEditingController.dispose();

    'pincodeVerificationPincodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          verificationControllerProvider.notifier,
        )
        .updatePincode(
          pincode: _pincodeVerificationPincodeTextEditingController.text,
        );
  }
}