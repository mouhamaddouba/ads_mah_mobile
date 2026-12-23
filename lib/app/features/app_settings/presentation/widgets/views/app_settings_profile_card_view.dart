import 'package:ads_mah_mobile/app/core/motion/app_count_up_text.dart';
import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_pressable.dart';
import 'package:ads_mah_mobile/app/features/auth/domain/entities/auth_user_data.dart';
import 'package:ads_mah_mobile/app/features/users/presentation/users_info/widgets/user_initials_avatar_widget.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/app_settings_controller_provider.dart';
import '../../values/account_texts.dart';

/// Who is signed in: a soft hero card with the gradient initials avatar, name, handle and email,
/// and three quick stats that count up when they arrive. Tapping opens the profile.
class AppSettingsProfileCardView extends ConsumerWidget {
  final AuthUserData user;
  final VoidCallback onTap;

  const AppSettingsProfileCardView({
    super.key,
    required this.user,
    required this.onTap,
  });

  static String displayNameOf(AuthUserData user) {
    final full = '${user.firstName} ${user.lastName}'.trim();
    return full.isNotEmpty ? full : user.username;
  }

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final texts = AccountTexts.of(context);
    final muted = scheme.onSurface.withValues(alpha: 0.55);
    final name = displayNameOf(user);

    final adsCount = ref.watch(appSettingsControllerProvider.select((v) => v.adsCount));
    final viewsCount = ref.watch(appSettingsControllerProvider.select((v) => v.viewsCount));
    final favoritesCount = ref.watch(appSettingsControllerProvider.select((v) => v.favoritesCount));

    return AppPressable(
      onTap: onTap,
      pressedScale: 0.985,
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: scheme.onSurface.withValues(alpha: 0.07)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.04),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // A faint wash of the avatar's own colors behind the top of the card
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: AlignmentDirectional.topStart.resolve(Directionality.of(context)),
                    radius: 1.3,
                    colors: [
                      UserInitialsAvatarWidget.gradientOf(name, dark: isDark).first.withValues(alpha: isDark ? 0.16 : 0.18),
                      scheme.surface.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      UserInitialsAvatarWidget(
                        name: name,
                        pictureUri: user.profilePictureUri,
                        size: 62,
                        withRing: true,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 19, height: 1.3, fontWeight: FontWeight.w800, color: scheme.onSurface),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              user.email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(fontSize: 13, height: 1.35, color: muted),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  texts.viewProfile,
                                  style: TextStyle(fontSize: 12.5, height: 1.2, fontWeight: FontWeight.w700, color: scheme.primary),
                                ),
                                Icon(Icons.chevron_right_rounded, size: 18, color: scheme.primary),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: scheme.onSurface.withValues(alpha: isDark ? 0.05 : 0.03),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        _Stat(value: adsCount, label: texts.ads, delay: 0),
                        _StatDivider(color: scheme.onSurface.withValues(alpha: 0.08)),
                        _Stat(value: viewsCount, label: texts.views, delay: 1),
                        _StatDivider(color: scheme.onSurface.withValues(alpha: 0.08)),
                        _Stat(value: favoritesCount, label: texts.saved, delay: 2),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final int? value;
  final String label;
  final int delay;

  const _Stat({
    required this.value,
    required this.label,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final style = TextStyle(fontSize: 20, height: 1.25, fontWeight: FontWeight.w800, color: scheme.onSurface);
    return Expanded(
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: AppMotion.medium,
            child: value == null
                ? Text('–', key: const ValueKey('none'), style: style.copyWith(color: scheme.onSurface.withValues(alpha: 0.25)))
                : AppCountUpText(
                    key: const ValueKey('value'),
                    value: value!,
                    delay: Duration(milliseconds: 120 + 90 * delay),
                    format: (v) => _compact(v.round()),
                    style: style,
                  ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 12, height: 1.3, fontWeight: FontWeight.w600, color: scheme.onSurface.withValues(alpha: 0.5)),
          ),
        ],
      ),
    );
  }

  static String _compact(int v) {
    if (v >= 1000000) return '${(v / 1000000).toStringAsFixed(1)}M';
    if (v >= 10000) return '${(v / 1000).round()}K';
    return '$v';
  }
}

class _StatDivider extends StatelessWidget {
  final Color color;

  const _StatDivider({required this.color});

  @override
  Widget build(BuildContext context) => Container(width: 1, height: 28, color: color);
}
