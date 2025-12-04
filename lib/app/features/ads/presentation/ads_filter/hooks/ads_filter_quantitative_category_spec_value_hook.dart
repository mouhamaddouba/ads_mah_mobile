import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/categories/domain/entities/quantitative_category_spec.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/ads_filter_controller_provider.dart';

TextEditingController useAdsFilterQuantitativeCategorySpecValue({
  required WidgetRef ref,
  String initialText = '',
  required QuantitativeCategorySpec spec,
  bool isForMaxValue = false,
}) {
  return use(
    _AdsFilterQuantitativeCategorySpecValueHook(
      ref: ref,
      initialText: initialText,
      isForMaxValue: isForMaxValue,
      spec: spec,
    ),
  );
}

class _AdsFilterQuantitativeCategorySpecValueHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;
  final QuantitativeCategorySpec spec;
  final bool isForMaxValue;

  const _AdsFilterQuantitativeCategorySpecValueHook({
    required this.ref,
    required this.initialText,
    required this.spec,
    required this.isForMaxValue,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _AdsFilterQuantitativeCategorySpecValueHookState();
}

class _AdsFilterQuantitativeCategorySpecValueHookState
    extends HookState<TextEditingController, _AdsFilterQuantitativeCategorySpecValueHook> {
  late final TextEditingController _adsFilterQuantitativeCategorySpecValueTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adsFilterQuantitativeCategorySpecValueTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adsFilterQuantitativeCategorySpecValueTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adsFilterQuantitativeCategorySpecValueTextEditingController;
  }

  @override
  void didUpdateHook(_AdsFilterQuantitativeCategorySpecValueHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adsFilterQuantitativeCategorySpecValueTextEditingController.removeListener(
      listener,
    );
    _adsFilterQuantitativeCategorySpecValueTextEditingController.dispose();

    'adsFilterQuantitativeCategorySpecValueTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      adsFilterControllerProvider.notifier,
    );
    controller.updateQuantitativeCategorySpecMinAndMaxValues(
      specId: hook.spec.id!,
      min:
          !hook.isForMaxValue ? _adsFilterQuantitativeCategorySpecValueTextEditingController.text : null,
      max: hook.isForMaxValue ? _adsFilterQuantitativeCategorySpecValueTextEditingController.text : null,
    );
  }
}