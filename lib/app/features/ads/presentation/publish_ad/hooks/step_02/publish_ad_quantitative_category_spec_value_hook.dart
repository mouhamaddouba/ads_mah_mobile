import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/@application/categories/domain/entities/quantitative_category_spec.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/publish_ad_controller_provider.dart';

TextEditingController usePublishAdQuantitativeCategorySpecValue({
  required WidgetRef ref,
  required QuantitativeCategorySpec spec,
  String initialText = '',
}) {
  return use(
    _PublishAdQuantitativeCategorySpecValueHook(
      ref: ref,
      spec: spec,
      initialText: initialText,
    ),
  );
}

class _PublishAdQuantitativeCategorySpecValueHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final QuantitativeCategorySpec spec;
  final String initialText;

  const _PublishAdQuantitativeCategorySpecValueHook({
    required this.ref,
    required this.spec,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _PublishAdQuantitativeCategorySpecValueHookState();
}

class _PublishAdQuantitativeCategorySpecValueHookState
    extends HookState<TextEditingController, _PublishAdQuantitativeCategorySpecValueHook> {
  late final TextEditingController _publishAdQuantitativeCategorySpecValueTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _publishAdQuantitativeCategorySpecValueTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _publishAdQuantitativeCategorySpecValueTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _publishAdQuantitativeCategorySpecValueTextEditingController;
  }

  @override
  void didUpdateHook(_PublishAdQuantitativeCategorySpecValueHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _publishAdQuantitativeCategorySpecValueTextEditingController.removeListener(
      listener,
    );
    _publishAdQuantitativeCategorySpecValueTextEditingController.dispose();

    'publishAdQuantitativeCategorySpecValueTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      publishAdControllerProvider.notifier,
    );
    controller.updateQuantitativeCategorySpecValue(
      specId: hook.spec.id,
      value: _publishAdQuantitativeCategorySpecValueTextEditingController.text,
    );
  }
}