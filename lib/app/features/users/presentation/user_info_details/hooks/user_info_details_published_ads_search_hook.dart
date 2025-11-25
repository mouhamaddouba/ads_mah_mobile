import 'package:ads_mah_mobile/app/core/extensions/object_extensions.dart';
import 'package:ads_mah_mobile/app/features/ads/presentation/ads/providers/ads_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/user_info_details/providers/user_info_details_controller_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

TextEditingController useUserInfoDetailsPublishedAdsSearch({
  required WidgetRef ref,
  String initialText = '',
}) {
  return use(
    _UserInfoDetailsPublishedAdsSearchHook(
      ref: ref,
      initialText: initialText,
    ),
  );
}

class _UserInfoDetailsPublishedAdsSearchHook extends Hook<TextEditingController> {
  final WidgetRef ref;
  final String initialText;

  const _UserInfoDetailsPublishedAdsSearchHook({
    required this.ref,
    required this.initialText,
  });

  @override
  HookState<TextEditingController, Hook<TextEditingController>> createState() =>
      _UserInfoDetailsPublishedAdsSearchHookState();
}

class _UserInfoDetailsPublishedAdsSearchHookState
    extends HookState<TextEditingController, _UserInfoDetailsPublishedAdsSearchHook> {
  late final TextEditingController _userInfoDetailsPublishedAdsSearchTextEditingController;

  @override
  void initHook() {
    super.initHook();
    _userInfoDetailsPublishedAdsSearchTextEditingController = TextEditingController(
      text: hook.initialText,
    );
    _userInfoDetailsPublishedAdsSearchTextEditingController.addListener(
      listener,
    );
  }

  @override
  TextEditingController build(BuildContext context) {
    return _userInfoDetailsPublishedAdsSearchTextEditingController;
  }

  @override
  void didUpdateHook(_UserInfoDetailsPublishedAdsSearchHook oldHook) {
    super.didUpdateHook(oldHook);
  }

  @override
  void dispose() {
    _userInfoDetailsPublishedAdsSearchTextEditingController.removeListener(
      listener,
    );
    _userInfoDetailsPublishedAdsSearchTextEditingController.dispose();

    'userInfoDetailsPublishedAdsSearchTextEditingController dispose'.log();

    super.dispose();
  }

  void listener() {
    final controller = hook.ref.read(
      userInfoDetailsControllerProvider.notifier,
    );
    controller.updatePublishedAdsSearchText(
      searchText: _userInfoDetailsPublishedAdsSearchTextEditingController.text,
    );

    final adsController = hook.ref.read(
      adsControllerProvider.notifier,
    );
    adsController.updateSearchText(
      searchText: _userInfoDetailsPublishedAdsSearchTextEditingController.text,
    );
  }
}