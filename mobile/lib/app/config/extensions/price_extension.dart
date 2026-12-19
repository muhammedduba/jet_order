import 'package:intl/intl.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';

/// The only place where prices are formatted.
///
/// Matches the Figma copy: `2.01 JOD`, `0.6 JOD`, `1,000.41 JOD`, `2,000 JOD`.
extension PriceExtension on num {
  static final NumberFormat _format = NumberFormat('#,##0.##', 'en');

  /// The plain number, `2.01`.
  String get amount => _format.format(this);

  /// `2.01 JOD`.
  String get jod => '$amount ${AppConstants.currency}';

  /// `3.90 JOD`, always two decimals (the big price on Product).
  String get jodFixed => '${toStringAsFixed(2)} ${AppConstants.currency}';

  /// `7.31JOD`, used on compact buttons.
  String get jodCompact => '$amount${AppConstants.currency}';
}
