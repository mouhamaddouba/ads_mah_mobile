import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/profile_controller_provider.dart';

TextEditingController useProfilePhoneNumber({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProfilePhoneNumberHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProfilePhoneNumberHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProfilePhoneNumberHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProfilePhoneNumberHookState();
}

class _ProfilePhoneNumberHookState extends HookState<TextEditingController, _ProfilePhoneNumberHook> {
  late final TextEditingController _profilePhoneNumberTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _profilePhoneNumberTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _profilePhoneNumberTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _profilePhoneNumberTextEditingController;
  }

  @override
  void didUpdateHook(_ProfilePhoneNumberHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _profilePhoneNumberTextEditingController.removeListener(
      listener,
    );
    _profilePhoneNumberTextEditingController.dispose();

    'profilePhoneNumberTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final user = hook.ref
        .read(
          profileControllerProvider,
        )
        .user;

    hook.ref
        .read(
          profileControllerProvider.notifier,
        )
        .updateUser(
          user: user?.copyWith(
              // phoneNumber: _profilePhoneNumberTextEditingController.text,
              ),
        );
  }
}