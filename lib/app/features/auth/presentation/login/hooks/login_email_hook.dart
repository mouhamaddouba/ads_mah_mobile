import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/login_controller_provider.dart';

TextEditingController useLoginEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _LoginEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _LoginEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _LoginEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _LoginEmailHookState();
}

class _LoginEmailHookState extends HookState<TextEditingController, _LoginEmailHook> {
  late final TextEditingController _loginEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _loginEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _loginEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _loginEmailTextEditingController;
  }

  @override
  void didUpdateHook(_LoginEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _loginEmailTextEditingController.removeListener(
      listener,
    );
    _loginEmailTextEditingController.dispose();

    'loginEmailTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      loginControllerProvider.notifier,
    );
    final user = hook.ref
        .read(
          loginControllerProvider,
        )
        .user;
    controller.updateUser(
      user: user.copyWith(
        email: _loginEmailTextEditingController.text,
      ),
    );
  }
}