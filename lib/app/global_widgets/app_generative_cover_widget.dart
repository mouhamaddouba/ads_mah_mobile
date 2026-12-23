import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Visual identity of a root category: two colors and an emblem.
class AppCategoryLook {
  final Color from;
  final Color to;
  final Color ink;
  final IconData icon;

  const AppCategoryLook({
    required this.from,
    required this.to,
    required this.ink,
    required this.icon,
  });

  static const _looks = <AppCategoryLook>[
    // 0 generic
    AppCategoryLook(from: Color(0xFFE9E2D3), to: Color(0xFFCFC4AE), ink: Color(0xFF5B513F), icon: Icons.sell_rounded),
    // 1 cars
    AppCategoryLook(from: Color(0xFFFFB36B), to: Color(0xFFE0603A), ink: Color(0xFF5A1E0C), icon: Icons.directions_car_filled_rounded),
    // 2 real estate
    AppCategoryLook(from: Color(0xFF9ED9C3), to: Color(0xFF2E8C6E), ink: Color(0xFF0D3A2C), icon: Icons.apartment_rounded),
    // 3 electronics
    AppCategoryLook(from: Color(0xFF9DB7FF), to: Color(0xFF4C5BD4), ink: Color(0xFF16195A), icon: Icons.smartphone_rounded),
    // 4 home
    AppCategoryLook(from: Color(0xFFF6D88F), to: Color(0xFFD69A2D), ink: Color(0xFF4E3305), icon: Icons.chair_rounded),
    // 5 fashion
    AppCategoryLook(from: Color(0xFFF5B2C8), to: Color(0xFFC9497A), ink: Color(0xFF4F0F27), icon: Icons.checkroom_rounded),
    // 6 jobs
    AppCategoryLook(from: Color(0xFFB9C7D6), to: Color(0xFF4F6478), ink: Color(0xFF15212D), icon: Icons.work_rounded),
    // 7 services
    AppCategoryLook(from: Color(0xFFC6E68F), to: Color(0xFF6E9D2B), ink: Color(0xFF223407), icon: Icons.handyman_rounded),
    // 8 pets
    AppCategoryLook(from: Color(0xFFD6B9F2), to: Color(0xFF8656C0), ink: Color(0xFF2C134A), icon: Icons.pets_rounded),
  ];

  /// Look for a category id (root ids 1-8, child ids like 301 map to their root).
  static AppCategoryLook forCategoryId(int? id) {
    if (id == null) return _looks.first;
    var root = id;
    while (root > 9) {
      root ~/= 10;
    }
    if (root >= 1 && root < _looks.length) return _looks[root];
    return _looks[(id.abs() % (_looks.length - 1)) + 1];
  }

  /// Best-effort look from a category title (real API categories have server ids).
  static AppCategoryLook forTitle(String? title, {int? fallbackId}) {
    final t = title ?? '';
    bool has(List<String> words) => words.any(t.contains);
    if (has(['سيار', 'مركب', 'دراج', 'قطع', 'Car', 'car'])) return _looks[1];
    if (has(['عقار', 'شق', 'أراض', 'بيت', 'منزل للبيع', 'Real'])) return _looks[2];
    if (has(['موبايل', 'إلكترون', 'لابتوب', 'ألعاب', 'جوال', 'Phone', 'Electr'])) return _looks[3];
    if (has(['أثاث', 'منزل', 'مطبخ', 'أجهزة', 'Home', 'Furn'])) return _looks[4];
    if (has(['أزياء', 'ملابس', 'موضة', 'أطفال', 'Fashion'])) return _looks[5];
    if (has(['وظ', 'عمل', 'Job'])) return _looks[6];
    if (has(['خدم', 'Service'])) return _looks[7];
    if (has(['حيوان', 'Pet'])) return _looks[8];
    return forCategoryId(fallbackId);
  }
}

/// An illustrated cover drawn in code, used when an ad has no photo (and by the mock backend).
///
/// Every cover is unique: the seed moves the color blobs, the emblem angle and the grain,
/// so a list of ads never looks like a wall of identical placeholders.
class AppGenerativeCoverWidget extends StatelessWidget {
  final AppCategoryLook look;
  final int seed;
  final double? width;
  final double? height;
  final BorderRadiusGeometry? borderRadius;

  const AppGenerativeCoverWidget({
    super.key,
    required this.look,
    required this.seed,
    this.width,
    this.height,
    this.borderRadius,
  });

  /// Parses `cover:<categoryId>:<seed>`.
  factory AppGenerativeCoverWidget.fromPath(
    String path, {
    double? width,
    double? height,
    BorderRadiusGeometry? borderRadius,
  }) {
    final parts = path.split(':');
    final categoryId = parts.length > 1 ? int.tryParse(parts[1]) : null;
    final seed = parts.length > 2 ? int.tryParse(parts[2]) ?? path.hashCode : path.hashCode;
    return AppGenerativeCoverWidget(
      look: AppCategoryLook.forCategoryId(categoryId),
      seed: seed,
      width: width,
      height: height,
      borderRadius: borderRadius,
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget child = CustomPaint(
      painter: _CoverPainter(look: look, seed: seed),
      size: Size(width ?? double.infinity, height ?? double.infinity),
    );
    if (borderRadius != null) {
      child = ClipRRect(borderRadius: borderRadius!, child: child);
    }
    return SizedBox(width: width, height: height, child: child);
  }
}

class _CoverPainter extends CustomPainter {
  final AppCategoryLook look;
  final int seed;

  _CoverPainter({
    required this.look,
    required this.seed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rnd = math.Random(seed);
    final rect = Offset.zero & size;
    final angle = rnd.nextDouble() * math.pi;

    // Base gradient
    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment(math.cos(angle), math.sin(angle)),
          end: Alignment(-math.cos(angle), -math.sin(angle)),
          colors: [look.from, look.to],
        ).createShader(rect),
    );

    // Soft light blobs
    for (var i = 0; i < 3; i++) {
      final c = Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height);
      final r = size.shortestSide * (0.35 + rnd.nextDouble() * 0.5);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [
              (i.isEven ? Colors.white : look.to).withValues(alpha: i.isEven ? 0.32 : 0.35),
              Colors.transparent,
            ],
          ).createShader(Rect.fromCircle(center: c, radius: r)),
      );
    }

    // Concentric "ripple" lines from a corner, like a stamp on paper
    final origin = Offset(rnd.nextBool() ? 0 : size.width, rnd.nextBool() ? 0 : size.height);
    final ripple = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..color = Colors.white.withValues(alpha: 0.18);
    for (var i = 1; i < 9; i++) {
      canvas.drawCircle(origin, size.longestSide * 0.12 * i, ripple);
    }

    // Emblem
    final iconSize = size.shortestSide * (0.62 + rnd.nextDouble() * 0.18);
    final tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(look.icon.codePoint),
        style: TextStyle(
          fontSize: iconSize,
          fontFamily: look.icon.fontFamily,
          package: look.icon.fontPackage,
          color: look.ink.withValues(alpha: 0.22),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    canvas.save();
    final center = Offset(
      size.width * (0.42 + rnd.nextDouble() * 0.2),
      size.height * (0.45 + rnd.nextDouble() * 0.15),
    );
    canvas.translate(center.dx, center.dy);
    canvas.rotate((rnd.nextDouble() - 0.5) * 0.5);
    // Shadow copy
    tp.paint(canvas, Offset(-tp.width / 2 + iconSize * 0.035, -tp.height / 2 + iconSize * 0.05));
    final front = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(look.icon.codePoint),
        style: TextStyle(
          fontSize: iconSize,
          fontFamily: look.icon.fontFamily,
          package: look.icon.fontPackage,
          color: Colors.white.withValues(alpha: 0.78),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    front.paint(canvas, Offset(-front.width / 2, -front.height / 2));
    canvas.restore();

    // Grain
    final grain = Paint()..color = look.ink.withValues(alpha: 0.06);
    final count = (size.width * size.height / 260).clamp(80, 1400).toInt();
    for (var i = 0; i < count; i++) {
      canvas.drawCircle(
        Offset(rnd.nextDouble() * size.width, rnd.nextDouble() * size.height),
        rnd.nextDouble() * 0.9 + 0.2,
        grain,
      );
    }
  }

  @override
  bool shouldRepaint(_CoverPainter oldDelegate) => oldDelegate.seed != seed || oldDelegate.look != look;
}
