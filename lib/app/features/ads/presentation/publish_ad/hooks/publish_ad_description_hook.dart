import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../providers/publish_ad_controller_provider.dart';

TextEditingController usePublishAdDescription({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PublishAdDescriptionHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PublishAdDescriptionHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PublishAdDescriptionHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _PublishAdDescriptionHookState();
}

class _PublishAdDescriptionHookState
    extends HookState<TextEditingController, _PublishAdDescriptionHook> {
  late final TextEditingController _publishAdDescriptionTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _publishAdDescriptionTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _publishAdDescriptionTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _publishAdDescriptionTextEditingController;
  }

  @override
  void didUpdateHook(_PublishAdDescriptionHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _publishAdDescriptionTextEditingController.removeListener(
      listener,
    );
    _publishAdDescriptionTextEditingController.dispose();

    'publishAdDescriptionTextEditingController dispose'.log();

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
        description: _publishAdDescriptionTextEditingController.text,
      ),
    );
  }
}