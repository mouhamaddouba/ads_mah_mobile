import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/profile_controller_provider.dart';

TextEditingController useProfileUsername({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProfileUsernameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProfileUsernameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProfileUsernameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProfileUsernameHookState();
}

class _ProfileUsernameHookState extends HookState<TextEditingController, _ProfileUsernameHook> {
  late final TextEditingController _profileusernameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _profileusernameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _profileusernameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _profileusernameTextEditingController;
  }

  @override
  void didUpdateHook(_ProfileUsernameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _profileusernameTextEditingController.removeListener(
      listener,
    );
    _profileusernameTextEditingController.dispose();

    'profileusernameTextEditingController dispose'.log();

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
              // username: _profileusernameTextEditingController.text,
              ),
        );
  }
}