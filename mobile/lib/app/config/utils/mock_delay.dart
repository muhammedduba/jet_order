import 'package:jet_order/app/config/constants/app_constants.dart';

/// Simulates network latency for fake repositories.
///
/// ```dart
/// final items = await MockDelay.run(() => _items);
/// ```
abstract final class MockDelay {
  /// Waits [AppConstants.mockDelay] (or [delay]) and returns [compute]'s value.
  static Future<T> run<T>(T Function() compute, {Duration? delay}) async {
    await Future<void>.delayed(delay ?? AppConstants.mockDelay);
    return compute();
  }
}
