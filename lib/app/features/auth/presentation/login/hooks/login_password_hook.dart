import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/login_controller_provider.dart';

TextEditingController useLoginPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _LoginPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _LoginPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _LoginPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _LoginPasswordHookState();
}

class _LoginPasswordHookState extends HookState<TextEditingController, _LoginPasswordHook> {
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
  void didUpdateHook(_LoginPasswordHook oldHook) {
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
    final controller = hook.ref.read(
      loginControllerProvider.notifier,
    );
    controller.updatePassword(
      password: _loginPasswordTextEditingController.text,
    );
  }
}