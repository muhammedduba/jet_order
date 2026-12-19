/// States an order can be in.
enum OrderState {
  /// The order is being prepared or delivered.
  active,

  /// The order arrived.
  delivered,

  /// Waiting for the shop.
  pending,

  /// Cancelled by the user or the shop.
  canceled,

  /// Paid back.
  refunded,
}
