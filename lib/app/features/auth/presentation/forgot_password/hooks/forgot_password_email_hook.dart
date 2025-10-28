import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/forgot_password/providers/forgot_password_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useForgotPasswordEmail({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ForgotPasswordEmailHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ForgotPasswordEmailHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ForgotPasswordEmailHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ForgotPasswordEmailHookState();
}

class _ForgotPasswordEmailHookState extends HookState<TextEditingController, _ForgotPasswordEmailHook> {
  late final TextEditingController _forgotPasswordEmailTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _forgotPasswordEmailTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _forgotPasswordEmailTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _forgotPasswordEmailTextEditingController;
  }

  @override
  void didUpdateHook(_ForgotPasswordEmailHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _forgotPasswordEmailTextEditingController.removeListener(
      listener,
    );
    _forgotPasswordEmailTextEditingController.dispose();

    'forgotPasswordEmailTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      forgotPasswordControllerProvider.notifier,
    );
    final user = hook.ref
        .read(
          forgotPasswordControllerProvider,
        )
        .user;
    controller.updateUser(
      user: user.copyWith(
        email: _forgotPasswordEmailTextEditingController.text,
      ),
    );
  }
}
