import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_controller_provider.dart';

TextEditingController useAdsSelectedAdMinPriceFilter({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AdsSelectedAdMinPriceFilterHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AdsSelectedAdMinPriceFilterHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AdsSelectedAdMinPriceFilterHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _AdsSelectedAdMinPriceFilterHookState();
}

class _AdsSelectedAdMinPriceFilterHookState
    extends HookState<TextEditingController, _AdsSelectedAdMinPriceFilterHook> {
  late final TextEditingController _adsSelectedAdMinPriceFilterTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adsSelectedAdMinPriceFilterTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adsSelectedAdMinPriceFilterTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adsSelectedAdMinPriceFilterTextEditingController;
  }

  @override
  void didUpdateHook(_AdsSelectedAdMinPriceFilterHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adsSelectedAdMinPriceFilterTextEditingController.removeListener(
      listener,
    );
    _adsSelectedAdMinPriceFilterTextEditingController.dispose();

    'adsSelectedAdMinPriceFilterTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      adsControllerProvider.notifier,
    );
    controller.updateSelectedAdMinPriceFilter(
      price: _adsSelectedAdMinPriceFilterTextEditingController.text,
    );
  }
}