import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ad_details/providers/ad_details_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useAdDetailsComplaintAdditionalInfo({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _AdDetailsComplaintAdditionalInfoHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _AdDetailsComplaintAdditionalInfoHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _AdDetailsComplaintAdditionalInfoHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _AdDetailsComplaintAdditionalInfoHookState();
}

class _AdDetailsComplaintAdditionalInfoHookState
    extends HookState<TextEditingController, _AdDetailsComplaintAdditionalInfoHook> {
  late final TextEditingController _adDetailsComplaintAdditionalInfoTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _adDetailsComplaintAdditionalInfoTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _adDetailsComplaintAdditionalInfoTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _adDetailsComplaintAdditionalInfoTextEditingController;
  }

  @override
  void didUpdateHook(_AdDetailsComplaintAdditionalInfoHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _adDetailsComplaintAdditionalInfoTextEditingController.removeListener(
      listener,
    );
    _adDetailsComplaintAdditionalInfoTextEditingController.dispose();

    'adDetailsComplaintAdditionalInfoTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      adDetailsControllerProvider.notifier,
    );
    controller.updateComplaintAdditionalInfo(
      complaintAdditionalInfo: _adDetailsComplaintAdditionalInfoTextEditingController.text,
    );
  }
}