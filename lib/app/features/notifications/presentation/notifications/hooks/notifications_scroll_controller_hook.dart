import 'package:ads_mah_mobile/app/features/notifications/presentation/notifications/providers/notifications_controller_provider.dart';
import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

ScrollController useNotificationsScrollController({
  required WidgetRef ref,
  required Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onError,
}) {
  return use(
    _NotificationsScrollControllerHook(
      ref: ref,
      onFailure: onError,
    ),
  );
}

class _NotificationsScrollControllerHook extends Hook<ScrollController> {
  final WidgetRef ref;
  final Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onFailure;

  const _NotificationsScrollControllerHook({
    required this.ref,
    required this.onFailure,
  });

  @override
  HookState<ScrollController, Hook<ScrollController>> createState() => _NotificationsScrollControllerHookState();
}

class _NotificationsScrollControllerHookState extends HookState<ScrollController, _NotificationsScrollControllerHook> {
  late final ScrollController _scrollController;

  @override
  void initHook() {
    super.initHook();

    _scrollController = ScrollController();
    _scrollController.addListener(
      listener,
    );
  }

  @override
  ScrollController build(
    BuildContext context,
  ) {
    return _scrollController;
  }

  @override
  void didUpdateHook(_NotificationsScrollControllerHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _scrollController.removeListener(
      listener,
    );
    _scrollController.dispose();

    super.dispose();
  }

  void listener() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      final controller = hook.ref.read(
        notificationsControllerProvider.notifier,
      );
      controller.getPage(
        onFailure: hook.onFailure,
      );
    }
  }
}
