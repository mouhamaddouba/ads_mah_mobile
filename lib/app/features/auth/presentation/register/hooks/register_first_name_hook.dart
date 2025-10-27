import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterFirstName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterFirstNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterFirstNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterFirstNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterFirstNameHookState();
}

class _RegisterFirstNameHookState extends HookState<TextEditingController, _RegisterFirstNameHook> {
  late final TextEditingController _registerFirstNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerFirstNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerFirstNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerFirstNameTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterFirstNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerFirstNameTextEditingController.removeListener(
      listener,
    );
    _registerFirstNameTextEditingController.dispose();

    'registerFirstNameTextEditingController dispose'.log();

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
        firstName: _registerFirstNameTextEditingController.text,
      ),
    );
  }
}