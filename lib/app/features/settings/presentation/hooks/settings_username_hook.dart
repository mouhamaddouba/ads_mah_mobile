import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsUsername({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsUsernameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsUsernameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsUsernameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsUsernameHookState();
}

class _SettingsUsernameHookState extends HookState<TextEditingController, _SettingsUsernameHook> {
  late final TextEditingController _settingsUsernameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsUsernameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsUsernameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsUsernameTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsUsernameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsUsernameTextEditingController.removeListener(
      listener,
    );
    _settingsUsernameTextEditingController.dispose();

    'settingsUsernameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      settingsControllerProvider.notifier,
    );

    final user = hook.ref
        .read(
          settingsControllerProvider,
        )
        .user;

    controller.updateUser(
      user: user?.copyWith(
        username: _settingsUsernameTextEditingController.text,
      ),
    );
  }
}