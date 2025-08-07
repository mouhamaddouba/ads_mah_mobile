import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/profile_controller_provider.dart';

TextEditingController useProfileNickName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProfileNickNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProfileNickNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProfileNickNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProfileNickNameHookState();
}

class _ProfileNickNameHookState extends HookState<TextEditingController, _ProfileNickNameHook> {
  late final TextEditingController _profileNickNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _profileNickNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _profileNickNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _profileNickNameTextEditingController;
  }

  @override
  void didUpdateHook(_ProfileNickNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _profileNickNameTextEditingController.removeListener(
      listener,
    );
    _profileNickNameTextEditingController.dispose();

    'profileNickNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final user = hook.ref
        .read(
          profileControllerProvider,
        )
        .user;

    hook.ref
        .read(
          profileControllerProvider.notifier,
        )
        .updateUser(
          user: user?.copyWith(
            nickName: _profileNickNameTextEditingController.text,
          ),
        );
  }
}
