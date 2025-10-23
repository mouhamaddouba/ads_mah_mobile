import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/settings_controller_provider.dart';

TextEditingController useSettingsPincode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SettingsPincodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SettingsPincodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SettingsPincodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SettingsPincodeHookState();
}

class _SettingsPincodeHookState extends HookState<TextEditingController, _SettingsPincodeHook> {
  late final TextEditingController _settingsPincodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _settingsPincodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _settingsPincodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _settingsPincodeTextEditingController;
  }

  @override
  void didUpdateHook(_SettingsPincodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _settingsPincodeTextEditingController.removeListener(
      listener,
    );
    _settingsPincodeTextEditingController.dispose();

    'settingsPincodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    //
  }
}