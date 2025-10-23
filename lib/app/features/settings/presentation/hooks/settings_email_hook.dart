import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsEmailHookState();
}

class _SettingsEmailHookState extends HookState<TextEditingController, _SettingsEmailHook> {
  late final TextEditingController _settingsEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsEmailTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsEmailTextEditingController.removeListener(
      listener,
    );
    _settingsEmailTextEditingController.dispose();

    'settingsEmailTextEditingController dispose'.log();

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
        email: _settingsEmailTextEditingController.text,
      ),
    );
  }
}