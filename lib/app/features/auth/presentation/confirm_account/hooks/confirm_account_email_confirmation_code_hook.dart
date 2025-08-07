import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/confirm_account_controller_provider.dart';

TextEditingController useConfirmAccountEmailConfirmationCode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ConfirmAccountEmailConfirmationCodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ConfirmAccountEmailConfirmationCodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ConfirmAccountEmailConfirmationCodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ConfirmAccountEmailConfirmationCodeHookState();
}

class _ConfirmAccountEmailConfirmationCodeHookState extends HookState<TextEditingController, _ConfirmAccountEmailConfirmationCodeHook> {
  late final TextEditingController _confirmAccountEmailConfirmationCodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _confirmAccountEmailConfirmationCodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _confirmAccountEmailConfirmationCodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _confirmAccountEmailConfirmationCodeTextEditingController;
  }

  @override
  void didUpdateHook(_ConfirmAccountEmailConfirmationCodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _confirmAccountEmailConfirmationCodeTextEditingController.removeListener(
      listener,
    );
    _confirmAccountEmailConfirmationCodeTextEditingController.dispose();

    'confirmAccountEmailConfirmationCodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          confirmAccountControllerProvider.notifier,
        )
        .updateEmailConfirmationCode(
          emailConfirmationCode: _confirmAccountEmailConfirmationCodeTextEditingController.text,
        );
  }
}
