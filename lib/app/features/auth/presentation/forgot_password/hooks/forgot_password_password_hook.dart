import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/forgot_password_controller_provider.dart';

TextEditingController useForgotPasswordPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordPasswordHookState();
}

class _ForgotPasswordPasswordHookState extends HookState<TextEditingController, _ForgotPasswordPasswordHook> {
  late final TextEditingController _forgotPasswordPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordPasswordTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordPasswordTextEditingController.dispose();

    'forgotPasswordPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          forgotPasswordControllerProvider.notifier,
        )
        .updatePassword(
          password: _forgotPasswordPasswordTextEditingController.text,
        );
  }
}