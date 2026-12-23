import 'package:ads_mah_mobile/app/global_widgets/app_image_widget.dart';
import 'package:flutter/material.dart';

/// Round avatar: the profile picture when there is one, otherwise the initials on a soft
/// gradient whose hue comes from the name, so the same person always gets the same colors.
class UserInitialsAvatarWidget extends StatelessWidget {
  final String? name;
  final String? pictureUri;
  final double size;
  final bool isOnline;
  final bool withRing;

  const UserInitialsAvatarWidget({
    super.key,
    required this.name,
    this.pictureUri,
    this.size = 52,
    this.isOnline = false,
    this.withRing = false,
  });

  static String initialsOf(String? name) {
    final words = (name ?? '').trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return '?';
    // Skip short Arabic articles/prefixes like "أبو" only when there is something after them
    final first = words.first.characters.first;
    if (words.length == 1) return first.toUpperCase();
    var second = words[1];
    if (second.startsWith('ال') && second.length > 2) second = second.substring(2);
    // A thin space keeps Arabic letters from joining into a word
    return '$first\u2009${second.characters.first}'.toUpperCase();
  }

  static List<Color> gradientOf(String? name, {bool dark = false}) {
    final hash = (name ?? '').runes.fold<int>(7, (h, r) => (h * 31 + r) & 0x7fffffff);
    final hue = (hash % 360).toDouble();
    return [
      HSLColor.fromAHSL(1, hue, 0.50, dark ? 0.52 : 0.66).toColor(),
      HSLColor.fromAHSL(1, (hue + 38) % 360, 0.48, dark ? 0.34 : 0.42).toColor(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = gradientOf(name, dark: dark);
    final hasPicture = pictureUri != null && pictureUri!.isNotEmpty;

    Widget avatar = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: colors,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.last.withValues(alpha: 0.30),
            blurRadius: size * 0.35,
            offset: Offset(0, size * 0.12),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: hasPicture
          ? AppImageWidget(
              path: pictureUri,
              width: size,
              height: size,
              fit: BoxFit.cover,
              isCircle: true,
              disablePreview: false,
            )
          : Text(
              initialsOf(name),
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: size * 0.36,
                height: 1.1,
              ),
            ),
    );

    if (withRing) {
      avatar = Container(
        padding: EdgeInsets.all(size * 0.05),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: scheme.surface,
          border: Border.all(color: colors.first.withValues(alpha: 0.5), width: 1.5),
        ),
        child: avatar,
      );
    }

    if (!isOnline) return avatar;

    final dot = (size * 0.26).clamp(10.0, 20.0);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        avatar,
        PositionedDirectional(
          bottom: size * 0.02,
          end: size * 0.02,
          child: Container(
            width: dot,
            height: dot,
            decoration: BoxDecoration(
              color: const Color(0xFF3DBE7A),
              shape: BoxShape.circle,
              border: Border.all(color: scheme.surface, width: dot * 0.2),
            ),
          ),
        ),
      ],
    );
  }
}
