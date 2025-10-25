import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsFirstName({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsFirstNameHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsFirstNameHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsFirstNameHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsFirstNameHookState();
}

class _SettingsFirstNameHookState extends HookState<TextEditingController, _SettingsFirstNameHook> {
  late final TextEditingController _settingsFirstNameTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsFirstNameTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsFirstNameTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsFirstNameTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsFirstNameHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsFirstNameTextEditingController.removeListener(
      listener,
    );
    _settingsFirstNameTextEditingController.dispose();

    'settingsFirstNameTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    if (hook.initialText != _settingsFirstNameTextEditingController.text) {
      _settingsFirstNameTextEditingController.text = hook.initialText;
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
        firstName: _settingsFirstNameTextEditingController.text,
      ),
    );
  }
}