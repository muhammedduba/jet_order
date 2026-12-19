import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/enums/state_status.dart';
import 'package:jet_order/app/core/data/models/cart_line.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Product page state: the product and the user's choices.
class ProductState extends Equatable {
  const ProductState({this.status = StateStatus.initial, this.product, this.variation, this.additions = const {}, this.quantity = 1});

  final StateStatus status;
  final Product? product;
  final ProductOption? variation;
  final Set<String> additions;
  final int quantity;

  /// The line that would go into the cart.
  CartLine? get line => product == null
      ? null
      : CartLine(product: product!, quantity: quantity, variation: variation, additions: product!.additions.where((a) => additions.contains(a.id)).toList());

  /// Price shown at the bottom.
  double get total => product == null ? 0 : (variation == null && additions.isEmpty ? product!.price * quantity : line!.total);

  ProductState copyWith({StateStatus? status, Product? product, ProductOption? variation, Set<String>? additions, int? quantity}) => ProductState(
    status: status ?? this.status,
    product: product ?? this.product,
    variation: variation ?? this.variation,
    additions: additions ?? this.additions,
    quantity: quantity ?? this.quantity,
  );

  @override
  List<Object?> get props => [status, product, variation, additions, quantity];
}

/// Loads a product and keeps the chosen options.
class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this._repo, this.id) : super(const ProductState());

  final CatalogRepository _repo;

  /// Product id.
  final String id;

  /// Loads the product. The data is local, so it shows at once; the fake
  /// delay is skipped to keep the hero flight smooth.
  void load() {
    final p = _repo.productNow(id);
    emit(ProductState(status: StateStatus.success, product: p));
  }

  /// Picks a variation.
  void pick(ProductOption option) => emit(state.copyWith(variation: option));

  /// Toggles an addition.
  void toggle(ProductOption option) {
    final next = {...state.additions};
    if (!next.remove(option.id)) next.add(option.id);
    emit(state.copyWith(additions: next));
  }

  /// Sets the quantity.
  void setQuantity(int q) => emit(state.copyWith(quantity: q));
}
