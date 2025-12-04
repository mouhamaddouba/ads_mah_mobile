import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_filter_controller_provider.dart';

TextEditingController useAdsFilterSelectedAdMinPriceFilter({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AdsFilterSelectedAdMinPriceFilterHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AdsFilterSelectedAdMinPriceFilterHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AdsFilterSelectedAdMinPriceFilterHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _AdsFilterSelectedAdMinPriceFilterHookState();
}

class _AdsFilterSelectedAdMinPriceFilterHookState
    extends HookState<TextEditingController, _AdsFilterSelectedAdMinPriceFilterHook> {
  late final TextEditingController _adsFilterSelectedAdMinPriceFilterTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adsFilterSelectedAdMinPriceFilterTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adsFilterSelectedAdMinPriceFilterTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adsFilterSelectedAdMinPriceFilterTextEditingController;
  }

  @override
  void didUpdateHook(_AdsFilterSelectedAdMinPriceFilterHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adsFilterSelectedAdMinPriceFilterTextEditingController.removeListener(
      listener,
    );
    _adsFilterSelectedAdMinPriceFilterTextEditingController.dispose();

    'adsFilterSelectedAdMinPriceFilterTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      adsFilterControllerProvider.notifier,
    );
    controller.updateSelectedAdMinPriceFilter(
      price: _adsFilterSelectedAdMinPriceFilterTextEditingController.text,
    );
  }
}