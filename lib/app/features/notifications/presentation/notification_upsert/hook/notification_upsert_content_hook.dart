import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

import '../providers/notification_upsert_controller_provider.dart';

TextEditingController useNotificationUpsertContent({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _NotificationUpsertContentHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _NotificationUpsertContentHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _NotificationUpsertContentHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _NotificationUpsertContentHookState();
}

class _NotificationUpsertContentHookState extends HookState<TextEditingController, _NotificationUpsertContentHook> {
  late final TextEditingController _notificationUpsertContentTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _notificationUpsertContentTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _notificationUpsertContentTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _notificationUpsertContentTextEditingController;
  }

  @override
  void didUpdateHook(_NotificationUpsertContentHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _notificationUpsertContentTextEditingController.removeListener(
      listener,
    );
    _notificationUpsertContentTextEditingController.dispose();

    'notificationUpsertContentTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          notificationUpsertControllerProvider.notifier,
        )
        .updateContent(
          value: _notificationUpsertContentTextEditingController.text,
        );
  }
}
