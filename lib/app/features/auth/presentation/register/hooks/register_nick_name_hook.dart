import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterNickName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterNickNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterNickNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterNickNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterNickNameHookState();
}

class _RegisterNickNameHookState extends HookState<TextEditingController, _RegisterNickNameHook> {
  late final TextEditingController _registerNickNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerNickNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerNickNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerNickNameTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterNickNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerNickNameTextEditingController.removeListener(
      listener,
    );
    _registerNickNameTextEditingController.dispose();

    'registerNickNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          registerControllerProvider.notifier,
        )
        .updateNickName(
          nickName: _registerNickNameTextEditingController.text,
        );
  }
}
