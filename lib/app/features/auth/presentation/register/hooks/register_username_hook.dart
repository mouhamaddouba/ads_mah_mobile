import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterUsername({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterUsernameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterUsernameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterUsernameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterUsernameHookState();
}

class _RegisterUsernameHookState extends HookState<TextEditingController, _RegisterUsernameHook> {
  late final TextEditingController _registerUsernameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerUsernameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerUsernameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerUsernameTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterUsernameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerUsernameTextEditingController.removeListener(
      listener,
    );
    _registerUsernameTextEditingController.dispose();

    'registerUsernameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      registerControllerProvider.notifier,
    );
    final user = hook.ref
        .read(
          registerControllerProvider,
        )
        .user;
    controller.updateUser(
      user: user.copyWith(
        username: _registerUsernameTextEditingController.text,
      ),
    );
  }
}
