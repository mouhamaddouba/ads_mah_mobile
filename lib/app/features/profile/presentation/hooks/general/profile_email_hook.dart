import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/profile_controller_provider.dart';

TextEditingController useProfileEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProfileEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProfileEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProfileEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProfileEmailHookState();
}

class _ProfileEmailHookState extends HookState<TextEditingController, _ProfileEmailHook> {
  late final TextEditingController _profileEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _profileEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _profileEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _profileEmailTextEditingController;
  }

  @override
  void didUpdateHook(_ProfileEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _profileEmailTextEditingController.removeListener(
      listener,
    );
    _profileEmailTextEditingController.dispose();

    'profileEmailTextEditingController dispose'.log();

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
            email: _profileEmailTextEditingController.text,
          ),
        );
  }
}
