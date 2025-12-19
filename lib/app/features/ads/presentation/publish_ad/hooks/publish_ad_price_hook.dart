import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/core/utils/app_function_utils.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/publish_ad/providers/publish_ad_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController usePublishAdPrice({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _PublishAdPriceHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _PublishAdPriceHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _PublishAdPriceHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _PublishAdPriceHookState();
}

class _PublishAdPriceHookState extends HookState<TextEditingController, _PublishAdPriceHook> {
  late final TextEditingController _publishAdPriceTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _publishAdPriceTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _publishAdPriceTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _publishAdPriceTextEditingController;
  }

  @override
  void didUpdateHook(_PublishAdPriceHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _publishAdPriceTextEditingController.removeListener(
      listener,
    );
    _publishAdPriceTextEditingController.dispose();

    'publishAdPriceTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final ad = hook.ref
        .read(
          publishAdControllerProvider,
        )
        .ad;
    final controller = hook.ref.read(
      publishAdControllerProvider.notifier,
    );
    AppFunctionUtils.delay(
      callback: () {
        controller.updateAd(
          ad: ad.copyWith(
            priceText: _publishAdPriceTextEditingController.text,
          ),
        );
      },
    );
  }
}