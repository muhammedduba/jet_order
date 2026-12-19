import 'package:material_ui/material_ui.dart';

/// Durations, curves and other constants used across the app.
///
/// Motion is tuned to feel calm and fluid: long, soft decelerations and
/// springs instead of linear or bouncy-cartoon timings.
abstract final class AppConstants {
  /// Splash screen total time before the app moves on.
  static const Duration splash = Duration(milliseconds: 3200);

  /// Very quick feedback (press, toggle).
  static const Duration fast = Duration(milliseconds: 180);

  /// Default UI motion.
  static const Duration normal = Duration(milliseconds: 320);

  /// Larger surfaces (sheets, cards morphing).
  static const Duration slow = Duration(milliseconds: 520);

  /// Page transitions.
  static const Duration page = Duration(milliseconds: 560);

  /// Very slow ambient motion (shimmer, idle loops).
  static const Duration ambient = Duration(milliseconds: 1600);

  /// Delay between two items of a staggered entrance.
  static const Duration staggerStep = Duration(milliseconds: 55);

  /// Simulated network latency for fake repositories.
  static const Duration mockDelay = Duration(milliseconds: 650);

  /// OTP resend countdown.
  static const Duration otpResend = Duration(seconds: 174);

  /// Auto-advance of the ads carousel.
  static const Duration adsAutoPlay = Duration(seconds: 4);

  /// Material 3 "emphasized decelerate"-like curve: quick start, long glide.
  static const Curve glide = Cubic(0.16, 1, 0.3, 1);

  /// Smooth in-out used for morphs.
  static const Curve morph = Cubic(0.65, 0, 0.35, 1);

  /// Slight overshoot used for pops.
  static const Curve pop = Cubic(0.34, 1.56, 0.64, 1);

  /// Default page size for fake lists.
  static const int otpLength = 4;

  /// The currency code shown next to prices.
  static const String currency = 'JOD';

  /// Number of decimals for JOD prices.
  static const int currencyDecimals = 2;
}
