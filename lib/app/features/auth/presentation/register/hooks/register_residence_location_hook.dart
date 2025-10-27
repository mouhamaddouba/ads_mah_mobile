import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/register_controller_provider.dart';

TextEditingController useRegisterResidenceLocation({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _RegisterResidenceLocationHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _RegisterResidenceLocationHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _RegisterResidenceLocationHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _RegisterResidenceLocationHookState();
}

class _RegisterResidenceLocationHookState extends HookState<TextEditingController, _RegisterResidenceLocationHook> {
  late final TextEditingController _registerResidenceLocationTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _registerResidenceLocationTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _registerResidenceLocationTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _registerResidenceLocationTextEditingController;
  }

  @override
  void didUpdateHook(_RegisterResidenceLocationHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _registerResidenceLocationTextEditingController.removeListener(
      listener,
    );
    _registerResidenceLocationTextEditingController.dispose();

    'registerResidenceLocationTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      registerControllerProvider.notifier,
    );
    final user = hook.ref
        .read(
          registerControllerProvider,
        )
        .user;
    controller.updateUser(
      user: user.copyWith(
        residenceLocation: _registerResidenceLocationTextEditingController.text,
      ),
    );
  }
}