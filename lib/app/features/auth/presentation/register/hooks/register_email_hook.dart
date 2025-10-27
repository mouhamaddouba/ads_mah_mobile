import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterEmailHookState();
}

class _RegisterEmailHookState extends HookState<TextEditingController, _RegisterEmailHook> {
  late final TextEditingController _registerEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerEmailTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerEmailTextEditingController.removeListener(
      listener,
    );
    _registerEmailTextEditingController.dispose();

    'registerEmailTextEditingController dispose'.log();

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
        email: _registerEmailTextEditingController.text,
      ),
    );
  }
}