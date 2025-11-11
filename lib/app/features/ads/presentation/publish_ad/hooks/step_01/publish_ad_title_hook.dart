import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/publish_ad_controller_provider.dart';

TextEditingController usePublishAdTitle({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PublishAdTitleHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PublishAdTitleHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PublishAdTitleHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _PublishAdTitleHookState();
}

class _PublishAdTitleHookState extends HookState<TextEditingController, _PublishAdTitleHook> {
  late final TextEditingController _publishAdTitleTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _publishAdTitleTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _publishAdTitleTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _publishAdTitleTextEditingController;
  }

  @override
  void didUpdateHook(_PublishAdTitleHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _publishAdTitleTextEditingController.removeListener(
      listener,
    );
    _publishAdTitleTextEditingController.dispose();

    'publishAdTitleTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      publishAdControllerProvider.notifier,
    );
    final ad = hook.ref
        .read(
          publishAdControllerProvider,
        )
        .ad;
    controller.updateAd(
      ad: ad.copyWith(
        title: _publishAdTitleTextEditingController.text,
      ),
    );
  }
}