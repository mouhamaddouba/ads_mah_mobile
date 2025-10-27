import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterPincode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterPincodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterPincodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterPincodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterPincodeHookState();
}

class _RegisterPincodeHookState extends HookState<TextEditingController, _RegisterPincodeHook> {
  late final TextEditingController _registerPincodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerPincodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerPincodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerPincodeTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterPincodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerPincodeTextEditingController.removeListener(
      listener,
    );
    _registerPincodeTextEditingController.dispose();

    'registerPincodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      registerControllerProvider.notifier,
    );
    controller.updatePinCode(
      pinCode: _registerPincodeTextEditingController.text,
    );
  }
}
