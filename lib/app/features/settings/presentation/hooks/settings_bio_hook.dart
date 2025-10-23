import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsBio({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsBioHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsBioHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsBioHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsBioHookState();
}

class _SettingsBioHookState extends HookState<TextEditingController, _SettingsBioHook> {
  late final TextEditingController _settingsBioTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsBioTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsBioTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsBioTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsBioHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsBioTextEditingController.removeListener(
      listener,
    );
    _settingsBioTextEditingController.dispose();

    'settingsBioTextEditingController dispose'.log();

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
        bio: _settingsBioTextEditingController.text,
      ),
    );
  }
}