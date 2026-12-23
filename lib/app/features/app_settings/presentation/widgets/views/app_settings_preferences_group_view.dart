import 'package:ads_mah_mobile/app/core/motion/app_motion.dart';
import 'package:ads_mah_mobile/app/core/motion/app_segmented_control.dart';
import 'package:ads_mah_mobile/app/core/motion/app_spring_switch.dart';
import 'package:ads_mah_mobile/app/core/themes/app_themes.dart';
import 'package:ads_mah_mobile/app/core/themes/providers/app_themes_provider.dart';
import 'package:ads_mah_mobile/l10n/app_localization.dart';
import 'package:ads_mah_mobile/l10n/providers/app_localization_provider.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../values/account_texts.dart';
import '../app_settings_group_widget.dart';
import '../app_settings_row_widget.dart';
import '../app_settings_theme_wipe.dart';

/// Dark mode (a springy switch, a sun that turns into a moon, and an ink wipe of the new paper
/// color across the screen) and the app language as a liquid segmented control.
class AppSettingsPreferencesGroupView extends ConsumerStatefulWidget {
  const AppSettingsPreferencesGroupView({
    super.key,
  });

  @override
  ConsumerState<AppSettingsPreferencesGroupView> createState() => _AppSettingsPreferencesGroupViewState();
}

class _AppSettingsPreferencesGroupViewState extends ConsumerState<AppSettingsPreferencesGroupView> {
  // Paper colors of the two themes, used by the wipe before the theme itself changes
  static const _lightPaper = Color(0xFFF6F2EA);
  static const _darkPaper = Color(0xFF14130F);

  final _switchKey = GlobalKey();

  /// The switch moves at once; the theme follows a beat later under the wipe
  bool? _pendingDark;

  @override
  Widget build(
    BuildContext context,
  ) {
    final scheme = Theme.of(context).colorScheme;
    final texts = AccountTexts.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isArabic = Localizations.localeOf(context).languageCode != 'en';
    final switchValue = _pendingDark ?? isDark;

    Future<void> toggleTheme(bool value) async {
      if (_pendingDark != null) return;
      setState(() => _pendingDark = value);
      await Future<void>.delayed(const Duration(milliseconds: 240));
      if (!mounted) return;
      final box = _switchKey.currentContext?.findRenderObject() as RenderBox?;
      final origin = box == null ? MediaQuery.sizeOf(context).center(Offset.zero) : box.localToGlobal(box.size.center(Offset.zero));
      await AppSettingsThemeWipe.run(
        context: context,
        origin: origin,
        color: value ? _darkPaper : _lightPaper,
        onCovered: () => ref.read(appThemesProvider).changeTheme(
              themeName: AppThemesKeys.theme01,
              themeMode: value ? ThemeMode.dark : ThemeMode.light,
            ),
      );
      if (mounted) setState(() => _pendingDark = null);
    }

    return AppSettingsGroupWidget(
      title: texts.preferences,
      children: [
        AppSettingsRowWidget(
          icon: Icons.dark_mode_rounded,
          tint: isDark ? const Color(0xFF8C9BFF) : scheme.tertiary,
          title: texts.darkMode,
          subtitle: isDark ? texts.darkModeOn : texts.darkModeOff,
          leading: AnimatedSwitcher(
            duration: AppMotion.slow,
            switchInCurve: AppMotion.softBack,
            switchOutCurve: AppMotion.emphasizedAccelerate,
            transitionBuilder: (child, animation) => RotationTransition(
              turns: Tween(begin: -0.35, end: 0.0).animate(animation),
              child: ScaleTransition(scale: animation, child: FadeTransition(opacity: animation, child: child)),
            ),
            child: Icon(
              isDark ? Icons.dark_mode_rounded : Icons.wb_sunny_rounded,
              key: ValueKey(isDark),
              size: 19,
              color: isDark ? const Color(0xFF8C9BFF) : scheme.tertiary,
            ),
          ),
          onTap: () => toggleTheme(!switchValue),
          trailing: AppSpringSwitch(
            key: _switchKey,
            value: switchValue,
            onChanged: toggleTheme,
          ),
        ),
        AppSettingsRowWidget(
          icon: Icons.translate_rounded,
          tint: const Color(0xFF3F7FB5),
          title: texts.language,
          showChevron: false,
          trailing: SizedBox(
            width: 168,
            child: AppSegmentedControl(
              height: 38,
              selectedIndex: isArabic ? 0 : 1,
              segments: const [
                AppSegment(label: 'العربية'),
                AppSegment(label: 'English'),
              ],
              onChanged: (index) => ref.read(appLocalizationProvider).changeLocale(
                    localeKey: index == 0 ? AppLocalization.arabicLocale : AppLocalization.englishLocale,
                  ),
            ),
          ),
        ),
      ],
    );
  }
}
