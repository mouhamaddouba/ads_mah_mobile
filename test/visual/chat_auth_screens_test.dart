import 'package:ads_mah_mobile/app.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/theme_mode_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/features/chat/providers/chat_repository_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'harness.dart';

/// Chat, auth, splash and notifications screens on the mock backend.
/// flutter test test/visual/chat_auth_screens_test.dart --dart-define=SHOTS=true --update-goldens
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

  Future<void> shot(WidgetTester tester, String name) async {
    if (!shots) return;
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../shots/chat_auth/${dark ? 'dark_' : ''}$name.png'));
  }

  bool want(String part) => only.isEmpty || only.split(',').contains(part);

  testWidgets('chat, auth, splash and notifications', (tester) async {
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
    // Splash intro frames
    await tester.pump(const Duration(milliseconds: 250));
    await shot(tester, '00_splash_a');
    await tester.pump(const Duration(milliseconds: 350));
    await shot(tester, '00_splash_b');
    await tester.pump(const Duration(milliseconds: 400));
    await shot(tester, '00_splash_c');
    await tester.pump(const Duration(milliseconds: 300));
    await shot(tester, '00_splash_d');
    await settle(tester, ms: 4000);

    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    final router = container.read(goRouterProvider);

    if (want('auth')) {
      router.push(AppRouterEnum.login.path);
      await settle(tester, ms: 1800);
      await shot(tester, '01_login');

      // Tap the demo card
      final demo = find.byKey(const ValueKey('demo-account-card'));
      if (demo.evaluate().isNotEmpty) {
        await tester.tap(demo);
        await settle(tester, ms: 900);
        await shot(tester, '02_login_filled');
      }
      final loginButton = find.text('تسجيل الدخول').last;
      await tester.tap(loginButton, warnIfMissed: false);
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 30));
      }
      await shot(tester, '02b_login_loading');
      await settle(tester, ms: 2500);

      router.push(AppRouterEnum.register.path);
      await settle(tester, ms: 1800);
      await shot(tester, '03_register');
      await tester.enterText(find.byType(TextField).last, 'new.user@adsmah.app');
      await settle(tester, ms: 400);
      await tester.tap(find.text('التالي').last, warnIfMissed: false);
      await settle(tester, ms: 2500);
      final pin = find.byType(EditableText);
      if (pin.evaluate().isNotEmpty) {
        await tester.enterText(pin.last, '123');
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 40));
        }
      }
      await shot(tester, '03b_register_otp');
      router.pop();
      await settle(tester, ms: 600);

      router.push(AppRouterEnum.forgotPassword.path);
      await settle(tester, ms: 1800);
      await shot(tester, '04_forgot_password');
      router.pop();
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

    if (want('chat')) {
      router.push(AppRouterEnum.chat.path);
      await tester.pump(const Duration(milliseconds: 100));
      await settle(tester, ms: 700);
      await shot(tester, '10_chats_entering');
      await settle(tester, ms: 2000);
      await shot(tester, '11_chats');

      final repo = container.read(chatRepositoryProvider);
      final chats = await tester.runAsync(() => repo.fetchChatsGraphQL(currentUserId: 1));
      router.push(AppRouterEnum.chatDetails.path, extra: {'chat': chats!.first});
      await settle(tester, ms: 2500);
      await shot(tester, '12_chat_details');

      final field = find.descendant(of: find.byType(Stack), matching: find.byType(TextField)).last;
      await tester.enterText(field, 'لسا متوفر؟ وكم آخر سعر');
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      await shot(tester, '13_chat_typed');

      await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
      for (var i = 0; i < 9; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      await shot(tester, '14_chat_send_flying');
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 25));
      }
      await shot(tester, '15_chat_send_landing');
      await settle(tester, ms: 700);
      await shot(tester, '16_chat_sent');
      await settle(tester, ms: 700);
      await shot(tester, '17_chat_read');
      await settle(tester, ms: 900);
      await shot(tester, '18_chat_typing');
      await settle(tester, ms: 2400);
      await shot(tester, '19_chat_reply');
      router.pop();
      await settle(tester, ms: 600);
      router.pop();
      await settle(tester, ms: 600);
    }

    if (want('notifications')) {
      router.push(AppRouterEnum.notifications.path);
      await tester.pump(const Duration(milliseconds: 100));
      await settle(tester, ms: 600);
      await shot(tester, '20_notifications_entering');
      await settle(tester, ms: 1800);
      await shot(tester, '21_notifications');
      router.pop();
    }

    // ignore: avoid_print
    print('OVERFLOWS: ${errors.toSet().join(' | ')}');

    await tester.pumpWidget(const SizedBox());
    await settle(tester, ms: 300);
    // The app installs its own error handlers; put the test ones back before the invariants check
    ErrorWidget.builder = errorWidgetBuilder;
    FlutterError.onError = oldOnError;
  }, timeout: const Timeout(Duration(minutes: 8)));
}
