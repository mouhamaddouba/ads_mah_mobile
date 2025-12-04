import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_filter_controller_provider.dart';

TextEditingController useAdsFilterSelectedAdMaxPriceFilter({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AdsFilterSelectedAdMaxPriceFilterHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AdsFilterSelectedAdMaxPriceFilterHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AdsFilterSelectedAdMaxPriceFilterHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _AdsFilterSelectedAdMaxPriceFilterHookState();
}

class _AdsFilterSelectedAdMaxPriceFilterHookState
    extends HookState<TextEditingController, _AdsFilterSelectedAdMaxPriceFilterHook> {
  late final TextEditingController _adsFilterSelectedAdMaxPriceFilterTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adsFilterSelectedAdMaxPriceFilterTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adsFilterSelectedAdMaxPriceFilterTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adsFilterSelectedAdMaxPriceFilterTextEditingController;
  }

  @override
  void didUpdateHook(_AdsFilterSelectedAdMaxPriceFilterHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adsFilterSelectedAdMaxPriceFilterTextEditingController.removeListener(
      listener,
    );
    _adsFilterSelectedAdMaxPriceFilterTextEditingController.dispose();

    'adsFilterSelectedAdMaxPriceFilterTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      adsFilterControllerProvider.notifier,
    );
    controller.updateSelectedAdMaxPriceFilter(
      price: _adsFilterSelectedAdMaxPriceFilterTextEditingController.text,
    );
  }
}