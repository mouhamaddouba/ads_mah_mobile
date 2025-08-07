import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useHomeSearch({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _HomeSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _HomeSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _HomeSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _HomeSearchHookState();
}

class _HomeSearchHookState extends HookState<TextEditingController, _HomeSearchHook> {
  late final TextEditingController _homeSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _homeSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _homeSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _homeSearchTextEditingController;
  }

  @override
  void didUpdateHook(_HomeSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _homeSearchTextEditingController.removeListener(
      listener,
    );
    _homeSearchTextEditingController.dispose();

    'homeSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    // final controller = hook.ref.read(
    //   homeControllerProvider.notifier,
    // );
    // controller.updateSearch(
    //   value: _homeSearchTextEditingController.text,
    // );
  }
}
