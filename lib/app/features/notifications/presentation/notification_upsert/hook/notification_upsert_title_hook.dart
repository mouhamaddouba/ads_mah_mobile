import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';

import '../providers/notification_upsert_controller_provider.dart';

TextEditingController useNotificationUpsertTitle({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _NotificationUpsertTitleHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _NotificationUpsertTitleHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _NotificationUpsertTitleHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _NotificationUpsertTitleHookState();
}

class _NotificationUpsertTitleHookState extends HookState<TextEditingController, _NotificationUpsertTitleHook> {
  late final TextEditingController _notificationUpsertTitleTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _notificationUpsertTitleTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _notificationUpsertTitleTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _notificationUpsertTitleTextEditingController;
  }

  @override
  void didUpdateHook(_NotificationUpsertTitleHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _notificationUpsertTitleTextEditingController.removeListener(
      listener,
    );
    _notificationUpsertTitleTextEditingController.dispose();

    'notificationUpsertTitleTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    hook.ref
        .read(
          notificationUpsertControllerProvider.notifier,
        )
        .updateTitle(
          value: _notificationUpsertTitleTextEditingController.text,
        );
  }
}
