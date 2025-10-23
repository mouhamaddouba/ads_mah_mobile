import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsPasswordConfirm({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsPasswordConfirmHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsPasswordConfirmHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsPasswordConfirmHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsPasswordConfirmHookState();
}

class _SettingsPasswordConfirmHookState extends HookState<TextEditingController, _SettingsPasswordConfirmHook> {
  late final TextEditingController _settingsPasswordConfirmTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsPasswordConfirmTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsPasswordConfirmTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsPasswordConfirmTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsPasswordConfirmHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsPasswordConfirmTextEditingController.removeListener(
      listener,
    );
    _settingsPasswordConfirmTextEditingController.dispose();

    'settingsPasswordConfirmTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    //
  }
}