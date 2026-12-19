import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/core/bloc/cart/cart_state.dart';
import 'package:jet_order/app/core/data/models/cart_line.dart';
import 'package:jet_order/app/core/data/models/product.dart';

/// App-wide cart.
class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  /// Adds [line] or merges it with an equal one.
  void add(CartLine line) {
    final lines = [...state.lines];
    final i = lines.indexWhere((l) => l.key == line.key);
    if (i >= 0) {
      lines[i] = lines[i].withQuantity(lines[i].quantity + line.quantity);
    } else {
      lines.add(line);
    }
    emit(state.copyWith(lines: lines, pulse: state.pulse + 1));
  }

  /// Quick add from a product card.
  void quickAdd(Product product) => add(CartLine(product: product, variation: product.variations.firstOrNull));

  /// Changes the quantity of the line with [key]; zero removes it.
  void setQuantity(String key, int quantity) {
    final lines = [
      for (final l in state.lines)
        if (l.key != key) l else if (quantity > 0) l.withQuantity(quantity),
    ];
    emit(state.copyWith(lines: lines));
  }

  /// Applies a discount code. Any non empty code gives 4 JOD in the mock.
  bool applyCode(String code) {
    if (code.trim().isEmpty) return false;
    emit(state.copyWith(discount: 4));
    return true;
  }

  /// Empties the cart.
  void clear() => emit(const CartState());
}
