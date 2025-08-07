import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useProductsSearch({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _ProductsSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _ProductsSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _ProductsSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _ProductsSearchHookState();
}

class _ProductsSearchHookState extends HookState<TextEditingController, _ProductsSearchHook> {
  late final TextEditingController _productsSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _productsSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _productsSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _productsSearchTextEditingController;
  }

  @override
  void didUpdateHook(_ProductsSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _productsSearchTextEditingController.removeListener(
      listener,
    );
    _productsSearchTextEditingController.dispose();

    'productsSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    // final controller = hook.ref.read(
    //   productsControllerProvider.notifier,
    // );
    // controller.updateSearch(
    //   value: _productsSearchTextEditingController.text,
    // );
  }
}
