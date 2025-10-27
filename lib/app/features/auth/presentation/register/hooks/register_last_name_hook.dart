import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterLastName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterLastNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterLastNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterLastNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterLastNameHookState();
}

class _RegisterLastNameHookState extends HookState<TextEditingController, _RegisterLastNameHook> {
  late final TextEditingController _registerLastNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerLastNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerLastNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerLastNameTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterLastNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerLastNameTextEditingController.removeListener(
      listener,
    );
    _registerLastNameTextEditingController.dispose();

    'registerLastNameTextEditingController dispose'.log();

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
        lastName: _registerLastNameTextEditingController.text,
      ),
    );
  }
}