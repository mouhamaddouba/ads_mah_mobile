import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/core/network/mock/app_mock_config.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/login/providers/login_controller_provider.dart';
import 'package:ads_mah_mobile/app/features/auth/presentation/widgets/auth_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

/// Shown while the app runs on the mock backend: one tap fills the demo credentials.
class LoginDemoAccountView extends HookConsumerWidget {
  const LoginDemoAccountView({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AuthTexts.of(context);
    final email = ref.watch(loginControllerProvider.select((value) => value.user.email));
    final password = ref.watch(loginControllerProvider.select((value) => value.password));
    final filled = email == AppMockConfig.demoEmail && password == AppMockConfig.demoPassword;
    final pulse = useAnimationController(duration: AppMotion.slow);

    return AppPressable(
      key: const ValueKey('demo-account-card'),
      onTap: () {
        final controller = ref.read(loginControllerProvider.notifier);
        final user = ref.read(loginControllerProvider).user;
        controller.updateUser(user: user.copyWith(email: AppMockConfig.demoEmail));
        controller.updatePassword(password: AppMockConfig.demoPassword);
        pulse.forward(from: 0);
      },
      child: AnimatedBuilder(
        animation: pulse,
        builder: (context, child) {
          // A ripple of saffron light runs over the card when it fills the form
          final t = pulse.value;
          return Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: scheme.tertiary.withValues(alpha: 0.10 + 0.10 * (1 - t) * (t > 0 ? 1 : 0)),
              border: Border.all(color: scheme.tertiary.withValues(alpha: 0.28)),
            ),
            child: child,
          );
        },
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(color: scheme.tertiary, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.key_rounded, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(texts.demoAccount, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: scheme.onSurface)),
                  const SizedBox(height: 2),
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: Text(
                      '${AppMockConfig.demoEmail}  ·  ${AppMockConfig.demoPassword}',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.55)),
                    ),
                  ),
                ],
              ),
            ),
            AnimatedSwitcher(
              duration: AppMotion.medium,
              switchInCurve: AppMotion.softBack,
              transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: FadeTransition(opacity: animation, child: child)),
              child: filled
                  ? Container(
                      key: const ValueKey('done'),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
                      child: Icon(Icons.check_rounded, size: 18, color: scheme.onPrimary),
                    )
                  : Container(
                      key: const ValueKey('fill'),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: scheme.surface, borderRadius: BorderRadius.circular(12)),
                      child: Icon(Icons.touch_app_rounded, size: 18, color: scheme.tertiary),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
