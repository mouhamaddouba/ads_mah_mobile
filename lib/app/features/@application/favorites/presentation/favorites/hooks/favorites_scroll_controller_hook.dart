import 'package:ads_mah_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/favorites_controller_provider.dart';

ScrollController useFavoritesScrollController({
  required WidgetRef ref,
  required Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onError,
}) {
  return use(
    _FavoritesScrollControllerHook(
      ref: ref,
      onFailure: onError,
    ),
  );
}

class _FavoritesScrollControllerHook extends Hook<ScrollController> {
  final WidgetRef ref;
  final Future<void> Function(
    String message,
    DialogTypeEnum dialogTypeEnum,
  ) onFailure;

  const _FavoritesScrollControllerHook({
    required this.ref,
    required this.onFailure,
  });

  @override
  HookState<ScrollController, Hook<ScrollController>> createState() => _FavoritesScrollControllerHookState();
}

class _FavoritesScrollControllerHookState extends HookState<ScrollController, _FavoritesScrollControllerHook> {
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
  void didUpdateHook(_FavoritesScrollControllerHook oldHook) {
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
        favoritesControllerProvider.notifier,
      );
      controller.getPage(
        onFailure: hook.onFailure,
      );
    }
  }
}
