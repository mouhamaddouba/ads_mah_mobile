import 'package:ads_mah_mobile/app.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/theme_mode_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'harness.dart';

/// Account tab and its sub pages, publish ad flow, search tab, favorites, my ads, boosts and the drawer.
/// flutter test test/visual/account_publish_screens_test.dart --dart-define=SHOTS=true --update-goldens
/// Add --dart-define=DARK=true for the dark theme and --dart-define=ONLY=account,search for a subset.
const shots = bool.fromEnvironment('SHOTS');
const dark = bool.fromEnvironment('DARK');
const only = String.fromEnvironment('ONLY');

void main() {
  setUpAll(() async {
    AppTestHarness.mockChannels();
    await AppTestHarness.loadFonts();
  });

  Future<void> settle(WidgetTester tester, {int ms = 1500}) async {
    for (var t = 0; t < ms; t += 100) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 40)));
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> frames(WidgetTester tester, int count, {int ms = 30}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(Duration(milliseconds: ms));
    }
  }

  Future<void> shot(WidgetTester tester, String name) async {
    if (!shots) return;
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../shots/account/${dark ? 'dark_' : ''}$name.png'));
  }

  bool want(String part) => only.isEmpty || only.split(',').contains(part);

  Future<bool> tapIfAny(WidgetTester tester, Finder finder) async {
    if (finder.evaluate().isEmpty) return false;
    await tester.tap(finder.first, warnIfMissed: false);
    return true;
  }

  /// Closes an alert dialog (mock backend failures) if one is showing.
  Future<void> dismissDialogs(WidgetTester tester) async {
    for (final label in ['موافق', 'OK', 'Ok']) {
      final f = find.text(label);
      if (f.evaluate().isNotEmpty) {
        await tester.tap(f.last, warnIfMissed: false);
        await settle(tester, ms: 500);
      }
    }
  }

  testWidgets('account, publish ad, search, favorites, my ads and boosts', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    MockDatabase.reset();
    await tester.runAsync(AppTestHarness.initStorage);

    final errorWidgetBuilder = ErrorWidget.builder;
    final errors = <String>[];
    final oldOnError = FlutterError.onError;
    FlutterError.onError = (details) {
      final text = details.exceptionAsString();
      if (text.contains('overflowed')) {
        errors.add(text.split('\n').first);
        return;
      }
      oldOnError?.call(details);
    };
    addTearDown(() => FlutterError.onError = oldOnError);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          themeModeProvider.overrideWith((ref) => dark ? ThemeMode.dark : ThemeMode.light),
        ],
        child: const App(),
      ),
    );
    await settle(tester, ms: 4500);

    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    final router = container.read(goRouterProvider);
    final dashboard = container.read(dashboardControllerProvider.notifier);

    // Guest account tab
    if (want('account') || want('guest')) {
      dashboard.updateSelectedPageKey(value: 'Settings');
      await settle(tester, ms: 2200);
      await shot(tester, '00_account_guest');
      dashboard.updateSelectedPageKey(value: 'Home');
      await settle(tester, ms: 600);
    }

    // Log in with the demo account
    final auth = container.read(authServiceProvider);
    var loginError = '';
    await tester.runAsync(() => auth.login(
          email: AppMockConfig.demoEmail,
          password: AppMockConfig.demoPassword,
          onSuccess: (_, __) async {},
          onFailure: (message, _) async => loginError = message,
        ));
    await settle(tester, ms: 1200);
    expect(loginError, isEmpty);
    router.go(AppRouterEnum.dashboard.path);
    await settle(tester, ms: 2500);

    if (want('account')) {
      dashboard.updateSelectedPageKey(value: 'Settings');
      await tester.pump(const Duration(milliseconds: 100));
      await frames(tester, 6, ms: 40);
      await shot(tester, '01_account_entering');
      await settle(tester, ms: 2200);
      await shot(tester, '02_account');
      final scrollable = find.byType(Scrollable);
      if (scrollable.evaluate().isNotEmpty) {
        await tester.drag(scrollable.first, const Offset(0, -700));
        await settle(tester, ms: 900);
        await shot(tester, '03_account_scrolled');
        await tester.drag(scrollable.first, const Offset(0, 700));
        await settle(tester, ms: 600);
      }

      router.push(AppRouterEnum.settings.path);
      await settle(tester, ms: 2200);
      await shot(tester, '04_settings');
      await dismissDialogs(tester);
      router.pop();
      await settle(tester, ms: 700);

      router.push(AppRouterEnum.security.path);
      await settle(tester, ms: 2200);
      await shot(tester, '05_security');
      await dismissDialogs(tester);
      router.pop();
      await settle(tester, ms: 700);

      router.push(AppRouterEnum.contactUs.path);
      await settle(tester, ms: 2200);
      await shot(tester, '06_contact_us');
      await dismissDialogs(tester);
      router.pop();
      await settle(tester, ms: 700);
      dashboard.updateSelectedPageKey(value: 'Home');
      await settle(tester, ms: 600);
    }

    if (want('search')) {
      dashboard.updateSelectedPageKey(value: 'Search');
      await tester.pump(const Duration(milliseconds: 100));
      await frames(tester, 6, ms: 40);
      await shot(tester, '10_search_entering');
      await settle(tester, ms: 2500);
      await shot(tester, '11_search');
      final filter = find.byKey(const ValueKey('search-filter-button'));
      if (await tapIfAny(tester, filter)) {
        await settle(tester, ms: 1800);
        await shot(tester, '12_search_filter');
        await tester.tapAt(const Offset(200, 30));
        await settle(tester, ms: 900);
      }
      // Search something that matches nothing to see the empty state
      final field = find.byType(TextField);
      if (field.evaluate().isNotEmpty) {
        await tester.enterText(field.first, 'zzzz');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pump(const Duration(milliseconds: 100));
        await frames(tester, 6, ms: 40);
        await shot(tester, '13_search_loading');
        await settle(tester, ms: 2500);
        await shot(tester, '14_search_empty');
        await tester.enterText(field.first, '');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await settle(tester, ms: 2000);
      }
      dashboard.updateSelectedPageKey(value: 'Home');
      await settle(tester, ms: 600);
    }

    if (want('favorites')) {
      dashboard.updateSelectedPageKey(value: 'Favorites');
      await settle(tester, ms: 2500);
      await shot(tester, '20_favorites');
      final tab = find.byKey(const ValueKey('favorites-tab-1'));
      if (await tapIfAny(tester, tab)) {
        await settle(tester, ms: 1800);
        await shot(tester, '21_favorites_followed');
      }
      dashboard.updateSelectedPageKey(value: 'Home');
      await settle(tester, ms: 600);
    }

    if (want('myads')) {
      router.push(AppRouterEnum.myAds.path);
      await settle(tester, ms: 2500);
      await shot(tester, '30_my_ads');
      final tab = find.byKey(const ValueKey('my-ads-tab-1'));
      if (await tapIfAny(tester, tab)) {
        await settle(tester, ms: 1800);
        await shot(tester, '31_my_ads_ended');
      }
      router.pop();
      await settle(tester, ms: 700);

      router.push(AppRouterEnum.adBoosts.path, extra: {'adId': 1});
      await settle(tester, ms: 2500);
      await shot(tester, '32_boosts');
      final option = find.byKey(const ValueKey('boost-option-0'));
      if (await tapIfAny(tester, option)) {
        await settle(tester, ms: 1500);
        await shot(tester, '33_boosts_selected');
      }
      router.pop();
      await settle(tester, ms: 700);
    }

    if (want('publish')) {
      router.push(AppRouterEnum.publishAd.path);
      await settle(tester, ms: 2500);
      await shot(tester, '40_publish_step1');
      final tile = find.byKey(const ValueKey('publish-category-tile-0'));
      if (await tapIfAny(tester, tile)) {
        await settle(tester, ms: 1200);
        await shot(tester, '41_publish_step1_selected');
      }
      router.pop();
      await settle(tester, ms: 700);
    }

    if (want('drawer')) {
      final scaffold = find.byType(Scaffold);
      if (scaffold.evaluate().isNotEmpty) {
        final state = tester.state<ScaffoldState>(scaffold.first);
        if (state.hasDrawer) {
          state.openDrawer();
          await settle(tester, ms: 1500);
          await shot(tester, '50_drawer');
          state.closeDrawer();
          await settle(tester, ms: 600);
        }
      }
    }

    // ignore: avoid_print
    print('OVERFLOWS: ${errors.toSet().join(' | ')}');

    await tester.pumpWidget(const SizedBox());
    await settle(tester, ms: 1500);
    // The app installs its own error handlers; put the test ones back before the invariants check
    ErrorWidget.builder = errorWidgetBuilder;
    FlutterError.onError = oldOnError;
  }, timeout: const Timeout(Duration(minutes: 8)));
}
