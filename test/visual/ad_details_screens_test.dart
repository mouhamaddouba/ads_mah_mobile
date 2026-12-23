// ignore_for_file: unawaited_futures

import 'package:ads_mah_mobile/app.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/core/network/mock/mock_database.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/theme_mode_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/providers/auth_service_provider.dart';
import 'package:ads_mah_mobile/app/routing/app_router_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'harness.dart';

/// Renders the ad details, price pulse and seller profile screens on the mock backend.
/// flutter test test/visual/ad_details_screens_test.dart --dart-define=SHOTS=true --update-goldens
/// Add --dart-define=DARK=true for the dark theme (files prefixed with dark_).
const shots = bool.fromEnvironment('SHOTS');
const darkTheme = bool.fromEnvironment('DARK');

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

  Future<void> tour(WidgetTester tester, {required bool dark}) async {
    final prefix = dark ? 'dark_' : '';
    Future<void> shot(String name) async {
      if (!shots) return;
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('shots/ad_details/$prefix$name.png'));
    }

    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    tester.view.padding = const FakeViewPadding(top: 141, bottom: 102);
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
    await settle(tester, ms: 4500);

    final container = ProviderScope.containerOf(tester.element(find.byType(App)));
    final router = container.read(goRouterProvider);

    // Log in with the demo account (favorites, follow, owner tools need it)
    final auth = container.read(authServiceProvider);
    await tester.runAsync(() => auth.login(
          email: AppMockConfig.demoEmail,
          password: AppMockConfig.demoPassword,
          onSuccess: (_, __) async {},
          onFailure: (_, __) async {},
        ),);
    await settle(tester, ms: 800);

    Finder scrollable() => find.byType(Scrollable).last;

    Future<void> scrollBy(double dy) async {
      await tester.drag(find.byType(CustomScrollView).last, Offset(0, -dy));
      await settle(tester, ms: 900);
    }

    // Ad 1: car, priced, same-category comparables, boosts
    router.push('/ad/1');
    await settle(tester, ms: 300);
    await shot('01_ad_loading');
    await settle(tester, ms: 2600);
    await shot('02_ad_top');
    await scrollBy(560);
    await shot('03_ad_pulse');
    await scrollBy(700);
    await shot('04_ad_specs_seller');
    await scrollBy(900);
    await shot('05_ad_bottom');

    // Toggle favorite mid-burst
    // Ad 1 is already a favorite of the demo user: unsave it, then save it again
    await tester.tap(find.byIcon(Icons.favorite_rounded).last);
    await settle(tester, ms: 900);
    final heart = find.byIcon(Icons.favorite_border_rounded);
    if (heart.evaluate().isNotEmpty) {
      await tester.tap(heart.last);
      await settle(tester, ms: 400);
      await shot('06_ad_favorite_toggle');
      await settle(tester, ms: 1200);
    }
    router.pop();
    await settle(tester, ms: 800);

    // Ad 12: phone, pulse from similar ads (fallback scope)
    router.push('/ad/12');
    await settle(tester, ms: 2800);
    await shot('07_ad12_top');
    await scrollBy(600);
    await shot('08_ad12_pulse');
    router.pop();
    await settle(tester, ms: 800);

    // Ad 32: current user's own ad (owner tools)
    router.push('/ad/32');
    await settle(tester, ms: 2800);
    await scrollBy(450);
    await shot('09_ad_owner');
    router.pop();
    await settle(tester, ms: 800);

    // Stretch: pull down past the top
    router.push('/ad/7');
    await settle(tester, ms: 2600);
    final gesture = await tester.startGesture(tester.getCenter(find.byType(CustomScrollView).last));
    await gesture.moveBy(const Offset(0, 90));
    await tester.pump(const Duration(milliseconds: 16));
    await gesture.moveBy(const Offset(0, 90));
    await tester.pump(const Duration(milliseconds: 16));
    await shot('10_ad_stretch');
    await gesture.up();
    await settle(tester, ms: 900);

    // Message the seller: no chat yet, so the contact page opens
    await tester.tap(find.byIcon(Icons.chat_bubble_rounded).last);
    await settle(tester, ms: 2500);
    await shot('10b_ad_contact');
    final opener = find.text('هل ما زال متوفراً؟');
    if (opener.evaluate().isNotEmpty) {
      await tester.tap(opener.last);
      await settle(tester, ms: 700);
      await shot('10c_ad_contact_opener');
    }
    router.pop();
    await settle(tester, ms: 800);
    router.pop();
    await settle(tester, ms: 800);

    // Seller profile
    router.push('/user/3');
    await settle(tester, ms: 400);
    await shot('11_user_loading');
    await settle(tester, ms: 2600);
    await shot('12_user_profile');
    await tester.drag(scrollable(), const Offset(0, -700));
    await settle(tester, ms: 1200);
    await shot('13_user_profile_scrolled');
    router.pop();
    await settle(tester, ms: 800);

    // ignore: avoid_print
    print('OVERFLOWS ($prefix): ${errors.toSet().join(' | ')}');
    expect(errors, isEmpty);

    await tester.pumpWidget(const SizedBox());
    await settle(tester, ms: 300);
  }

  testWidgets(
    'ad details and seller profile',
    (tester) async {
      final errorWidgetBuilder = ErrorWidget.builder;
      await tour(tester, dark: darkTheme);
      // The app installs its own error widget; put the test one back before the invariants check
      ErrorWidget.builder = errorWidgetBuilder;
    },
    timeout: const Timeout(Duration(minutes: 6)),
  );
}
