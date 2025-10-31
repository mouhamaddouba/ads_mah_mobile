import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/security_controller_provider.dart';

TextEditingController useSecurityPasswordChangeCurrentPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SecurityPasswordChangeCurrentPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SecurityPasswordChangeCurrentPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SecurityPasswordChangeCurrentPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SecurityPasswordChangeCurrentPasswordHookState();
}

class _SecurityPasswordChangeCurrentPasswordHookState extends HookState<TextEditingController, _SecurityPasswordChangeCurrentPasswordHook> {
  late final TextEditingController _securityPasswordChangeCurrentPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _securityPasswordChangeCurrentPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _securityPasswordChangeCurrentPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _securityPasswordChangeCurrentPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_SecurityPasswordChangeCurrentPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _securityPasswordChangeCurrentPasswordTextEditingController.removeListener(
      listener,
    );
    _securityPasswordChangeCurrentPasswordTextEditingController.dispose();

    'securityPasswordChangeCurrentPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      securityControllerProvider.notifier,
    );
    controller.updateCurrentPassword(
      currentPassword: _securityPasswordChangeCurrentPasswordTextEditingController.text,
    );
  }
}