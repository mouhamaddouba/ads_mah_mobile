import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/security_controller_provider.dart';

TextEditingController useSecurityPasswordChangeNewPassword({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _SecurityPasswordChangeNewPasswordHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _SecurityPasswordChangeNewPasswordHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _SecurityPasswordChangeNewPasswordHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _SecurityPasswordChangeNewPasswordHookState();
}

class _SecurityPasswordChangeNewPasswordHookState extends HookState<TextEditingController, _SecurityPasswordChangeNewPasswordHook> {
  late final TextEditingController _securityPasswordChangeNewPasswordTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _securityPasswordChangeNewPasswordTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _securityPasswordChangeNewPasswordTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _securityPasswordChangeNewPasswordTextEditingController;
  }

  @override
  void didUpdateHook(_SecurityPasswordChangeNewPasswordHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _securityPasswordChangeNewPasswordTextEditingController.removeListener(
      listener,
    );
    _securityPasswordChangeNewPasswordTextEditingController.dispose();

    'securityPasswordChangeNewPasswordTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      securityControllerProvider.notifier,
    );
    controller.updateNewPassword(
      newPassword: _securityPasswordChangeNewPasswordTextEditingController.text,
    );
  }
}