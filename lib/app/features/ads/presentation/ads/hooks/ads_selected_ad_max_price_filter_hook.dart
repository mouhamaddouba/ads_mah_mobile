import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_controller_provider.dart';

TextEditingController useAdsSelectedAdMaxPriceFilter({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AdsSelectedAdMaxPriceFilterHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AdsSelectedAdMaxPriceFilterHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AdsSelectedAdMaxPriceFilterHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _AdsSelectedAdMaxPriceFilterHookState();
}

class _AdsSelectedAdMaxPriceFilterHookState
    extends HookState<TextEditingController, _AdsSelectedAdMaxPriceFilterHook> {
  late final TextEditingController _adsSelectedAdMaxPriceFilterTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adsSelectedAdMaxPriceFilterTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adsSelectedAdMaxPriceFilterTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adsSelectedAdMaxPriceFilterTextEditingController;
  }

  @override
  void didUpdateHook(_AdsSelectedAdMaxPriceFilterHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adsSelectedAdMaxPriceFilterTextEditingController.removeListener(
      listener,
    );
    _adsSelectedAdMaxPriceFilterTextEditingController.dispose();

    'adsSelectedAdMaxPriceFilterTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      adsControllerProvider.notifier,
    );
    controller.updateSelectedAdMaxPriceFilter(
      price: _adsSelectedAdMaxPriceFilterTextEditingController.text,
    );
  }
}