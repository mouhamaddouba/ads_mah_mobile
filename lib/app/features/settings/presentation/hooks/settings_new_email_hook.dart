import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsNewEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsNewEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsNewEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsNewEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _SettingsNewEmailHookState();
}

class _SettingsNewEmailHookState extends HookState<TextEditingController, _SettingsNewEmailHook> {
  late final TextEditingController _settingsNewEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsNewEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsNewEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsNewEmailTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsNewEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsNewEmailTextEditingController.removeListener(
      listener,
    );
    _settingsNewEmailTextEditingController.dispose();

    'settingsNewEmailTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      settingsControllerProvider.notifier,
    );
    controller.updateNewEmail(
      newEmail: _settingsNewEmailTextEditingController.text,
    );
  }
}