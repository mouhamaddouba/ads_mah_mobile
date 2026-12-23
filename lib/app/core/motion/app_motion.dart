import 'package:flutter/animation.dart';
import 'package:flutter/physics.dart';

/// Motion tokens of the app.
///
/// One vocabulary for every animation: short, soft and physical, the way the Claude iOS app feels.
/// Nothing snaps, nothing bounces for show, everything settles.
abstract class AppMotion {
  ///region Durations
  static const instant = Duration(milliseconds: 90);
  static const quick = Duration(milliseconds: 180);
  static const medium = Duration(milliseconds: 320);
  static const slow = Duration(milliseconds: 520);
  static const page = Duration(milliseconds: 460);
  static const pageReverse = Duration(milliseconds: 380);

  /// Delay between two items of a staggered list.
  static const stagger = Duration(milliseconds: 45);

  ///endregion Durations

  ///region Curves
  /// Material 3 "emphasized": fast start, long gentle landing.
  static const emphasized = Cubic(0.2, 0.0, 0.0, 1.0);
  static const emphasizedDecelerate = Cubic(0.05, 0.7, 0.1, 1.0);
  static const emphasizedAccelerate = Cubic(0.3, 0.0, 0.8, 0.15);
  static const standard = Cubic(0.2, 0.0, 0.0, 1.0);

  /// Slight overshoot used for things that "land" (badges, hearts, chips).
  static const softBack = Cubic(0.34, 1.36, 0.64, 1.0);

  ///endregion Curves

  ///region Springs
  /// Press feedback: stiff and well damped.
  static const pressSpring = SpringDescription(mass: 1, stiffness: 520, damping: 34);

  /// Things that travel (nav indicator, sheets): soft and critically damped-ish.
  static const travelSpring = SpringDescription(mass: 1, stiffness: 260, damping: 26);

  /// Trailing edge of a travelling blob: looser so the shape stretches then catches up.
  static const lagSpring = SpringDescription(mass: 1, stiffness: 150, damping: 20);

  ///endregion Springs
}
