import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsResidenceLocation({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsResidenceLocationHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsResidenceLocationHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsResidenceLocationHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsResidenceLocationHookState();
}

class _SettingsResidenceLocationHookState extends HookState<TextEditingController, _SettingsResidenceLocationHook> {
  late final TextEditingController _settingsResidenceLocationTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsResidenceLocationTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsResidenceLocationTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsResidenceLocationTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsResidenceLocationHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsResidenceLocationTextEditingController.removeListener(
      listener,
    );
    _settingsResidenceLocationTextEditingController.dispose();

    'settingsResidenceLocationTextEditingController dispose'.log();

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
        residenceLocation: _settingsResidenceLocationTextEditingController.text,
      ),
    );
  }
}