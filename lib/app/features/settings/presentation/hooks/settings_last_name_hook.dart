import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsLastName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsLastNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsLastNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsLastNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsLastNameHookState();
}

class _SettingsLastNameHookState extends HookState<TextEditingController, _SettingsLastNameHook> {
  late final TextEditingController _settingsLastNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsLastNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsLastNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsLastNameTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsLastNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsLastNameTextEditingController.removeListener(
      listener,
    );
    _settingsLastNameTextEditingController.dispose();

    'settingsLastNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    if (hook.initialText == _settingsLastNameTextEditingController.text) {
      return;
    }

    final controller = hook.ref.read(
      settingsControllerProvider.notifier,
    );
    final user = hook.ref
        .read(
          settingsControllerProvider,
        )
        .user;
    controller.updateUser(
      user: user.copyWith(
        lastName: _settingsLastNameTextEditingController.text,
      ),
    );
  }
}
