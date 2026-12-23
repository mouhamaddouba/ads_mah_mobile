import 'package:ads_mah_mobile/app/core/themes/providers/theme_mode_provider.dart';
import 'package:ads_mah_mobile/app.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/features/dashboard/presentation/providers/dashboard_controller_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'harness.dart';

/// Renders every main screen of the app on the mock backend.
/// flutter test test/visual/app_screens_test.dart --dart-define=SHOTS=true --update-goldens
const shots = bool.fromEnvironment('SHOTS');
const dark = bool.fromEnvironment('DARK');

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

  Future<void> shot(WidgetTester tester, String name) async {
    if (!shots) return;
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/${dark ? 'dark_' : ''}$name.png'));
  }

  testWidgets('app tour on the mock backend', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    MockDatabase.reset();
    await tester.runAsync(AppTestHarness.initStorage);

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
    await settle(tester, ms: 500);
    await shot(tester, '00_splash');
    await settle(tester, ms: 4000);
    await shot(tester, '01_home_guest');

    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    final router = container.read(goRouterProvider);

    // Ad details as guest
    router.push('/ad/1');
    await settle(tester, ms: 2500);
    await shot(tester, '02_ad_details');
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -900));
    await settle(tester, ms: 800);
    await shot(tester, '03_ad_details_scrolled');
    router.pop();
    await settle(tester, ms: 800);

    // Login screen
    router.push(AppRouterEnum.login.path);
    await settle(tester, ms: 1500);
    await shot(tester, '04_login');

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
    await settle(tester, ms: 3000);
    await shot(tester, '05_home_user');

    final dashboard = container.read(dashboardControllerProvider.notifier);
    for (final (key, name) in [('Search', '06_search'), ('Favorites', '07_favorites'), ('Settings', '08_settings')]) {
      dashboard.updateSelectedPageKey(value: key);
      await settle(tester, ms: 2500);
      await shot(tester, name);
    }
    dashboard.updateSelectedPageKey(value: 'Home');
    await settle(tester, ms: 800);

    router.push(AppRouterEnum.myAds.path);
    await settle(tester, ms: 2500);
    await shot(tester, '09_my_ads');
    router.pop();

    router.push('/user/3');
    await settle(tester, ms: 2500);
    await shot(tester, '10_user_profile');
    router.pop();

    router.push(AppRouterEnum.chat.path);
    await settle(tester, ms: 2500);
    await shot(tester, '11_chats');

    final repo = container.read(chatRepositoryProvider);
    final chats = await tester.runAsync(() => repo.fetchChatsGraphQL(currentUserId: 1));
    router.push(AppRouterEnum.chatDetails.path, extra: {'chat': chats!.first});
    await settle(tester, ms: 2500);
    await shot(tester, '12_chat_details');
    router.pop();
    router.pop();

    router.push(AppRouterEnum.publishAd.path);
    await settle(tester, ms: 2500);
    await shot(tester, '13_publish_ad');
    router.pop();

    router.push(AppRouterEnum.notifications.path);
    await settle(tester, ms: 2000);
    await shot(tester, '14_notifications');
    router.pop();

    // ignore: avoid_print
    print('OVERFLOWS: ${errors.toSet().join(' | ')}');

    await tester.pumpWidget(const SizedBox());
    await settle(tester, ms: 300);
  }, timeout: const Timeout(Duration(minutes: 6)));
}
