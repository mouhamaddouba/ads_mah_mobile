import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useAdsSearch({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AdsSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AdsSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AdsSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() => _AdsSearchHookState();
}

class _AdsSearchHookState extends HookState<TextEditingController, _AdsSearchHook> {
  late final TextEditingController _adsSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adsSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adsSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adsSearchTextEditingController;
  }

  @override
  void didUpdateHook(_AdsSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adsSearchTextEditingController.removeListener(
      listener,
    );
    _adsSearchTextEditingController.dispose();

    'adsSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final adsController = hook.ref.read(
      adsControllerProvider.notifier,
    );
    adsController.updateSearchText(
      searchText: _adsSearchTextEditingController.text,
    );
  }
}