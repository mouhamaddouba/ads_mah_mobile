import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/confirm_account_controller_provider.dart';

TextEditingController useConfirmAccountPhoneNumberConfirmationCode({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ConfirmAccountPhoneNumberConfirmationCodeHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ConfirmAccountPhoneNumberConfirmationCodeHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ConfirmAccountPhoneNumberConfirmationCodeHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ConfirmAccountPhoneNumberConfirmationCodeHookState();
}

class _ConfirmAccountPhoneNumberConfirmationCodeHookState extends HookState<TextEditingController, _ConfirmAccountPhoneNumberConfirmationCodeHook> {
  late final TextEditingController _confirmAccountPhoneNumberConfirmationCodeTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _confirmAccountPhoneNumberConfirmationCodeTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _confirmAccountPhoneNumberConfirmationCodeTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _confirmAccountPhoneNumberConfirmationCodeTextEditingController;
  }

  @override
  void didUpdateHook(_ConfirmAccountPhoneNumberConfirmationCodeHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _confirmAccountPhoneNumberConfirmationCodeTextEditingController.removeListener(
      listener,
    );
    _confirmAccountPhoneNumberConfirmationCodeTextEditingController.dispose();

    'confirmAccountPhoneNumberConfirmationCodeTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          confirmAccountControllerProvider.notifier,
        )
        .updatePhoneNumberConfirmationCode(
          phoneNumberConfirmationCode: _confirmAccountPhoneNumberConfirmationCodeTextEditingController.text,
        );
  }
}
