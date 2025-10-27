import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterBio({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterBioHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterBioHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterBioHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterBioHookState();
}

class _RegisterBioHookState extends HookState<TextEditingController, _RegisterBioHook> {
  late final TextEditingController _registerBioTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerBioTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerBioTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerBioTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterBioHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerBioTextEditingController.removeListener(
      listener,
    );
    _registerBioTextEditingController.dispose();

    'registerBioTextEditingController dispose'.log();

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
        bio: _registerBioTextEditingController.text,
      ),
    );
  }
}