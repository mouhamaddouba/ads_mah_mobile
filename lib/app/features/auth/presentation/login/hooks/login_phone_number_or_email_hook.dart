import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/login_controller_provider.dart';

TextEditingController useLoginPhoneNumberOrEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _LoginPhoneNumberOrEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _LoginPhoneNumberOrEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _LoginPhoneNumberOrEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _LoginPhoneNumberOrEmailHookState();
}

class _LoginPhoneNumberOrEmailHookState extends HookState<TextEditingController, _LoginPhoneNumberOrEmailHook> {
  late final TextEditingController _loginPhoneNumberOrEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _loginPhoneNumberOrEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _loginPhoneNumberOrEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _loginPhoneNumberOrEmailTextEditingController;
  }

  @override
  void didUpdateHook(_LoginPhoneNumberOrEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _loginPhoneNumberOrEmailTextEditingController.removeListener(
      listener,
    );
    _loginPhoneNumberOrEmailTextEditingController.dispose();

    'loginPhoneNumberOrEmailTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          loginControllerProvider.notifier,
        )
        .updatePhoneNumberOrEmail(
          phoneNumberOrEmail: _loginPhoneNumberOrEmailTextEditingController.text,
        );
  }
}
