/// Status every controller state carries.
enum StateStatus {
  /// Nothing happened yet.
  initial,

  /// Data is loading.
  loading,

  /// Data loaded.
  success,

  /// Loaded, but nothing to show.
  empty,

  /// Loading failed.
  failure;

  /// Whether the status is [loading] or [initial].
  bool get isLoading => this == loading || this == initial;
}
