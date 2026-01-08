import 'package:ads_mah_mobile/app/global_widgets/app_blocking_loading_widget.dart';
import 'package:ads_mah_mobile/l10n/localizations/app_localizations.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localizations_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../routing/app_router_provider.dart';

extension RefExtensions on Ref {
  void showLoading({
    String? title,
    String? description,
  }) {
    read(
      appBlockingLoadingStateProvider.notifier,
    ).state = AppBlockingLoadingState(
      isLoading: true,
      title: title,
      description: description,
    );
  }

  void hideLoading() {
    read(
      appBlockingLoadingStateProvider.notifier,
    ).state = AppBlockingLoadingState(
      isLoading: false,
    );
  }

  GoRouter get router => read(
    goRouterProvider,
  );

  AppLocalizations get localizations => read(
    appLocalizationsProvider,
  );
}
