import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/core/data/models/shop.dart';

/// Filter choices.
class SearchFilterState extends Equatable {
  const SearchFilterState({
    this.byCategory = true,
    this.categories = const {ShopKind.food},
    this.byClosest = false,
    this.meters = 200,
    this.byPrice = true,
    this.min = 2.14,
    this.max = 20.17,
  });

  final bool byCategory;
  final Set<ShopKind> categories;
  final bool byClosest;
  final int meters;
  final bool byPrice;
  final double min;
  final double max;

  SearchFilterState copyWith({bool? byCategory, Set<ShopKind>? categories, bool? byClosest, int? meters, bool? byPrice, double? min, double? max}) =>
      SearchFilterState(
        byCategory: byCategory ?? this.byCategory,
        categories: categories ?? this.categories,
        byClosest: byClosest ?? this.byClosest,
        meters: meters ?? this.meters,
        byPrice: byPrice ?? this.byPrice,
        min: min ?? this.min,
        max: max ?? this.max,
      );

  @override
  List<Object?> get props => [byCategory, categories, byClosest, meters, byPrice, min, max];
}

/// Holds the filter sheet choices.
class SearchFilterCubit extends Cubit<SearchFilterState> {
  SearchFilterCubit() : super(const SearchFilterState());

  void toggleCategoryFilter() => emit(state.copyWith(byCategory: !state.byCategory));
  void toggleClosest() => emit(state.copyWith(byClosest: !state.byClosest));
  void togglePrice() => emit(state.copyWith(byPrice: !state.byPrice));

  /// Adds or removes a category.
  void toggleKind(ShopKind k) {
    final next = {...state.categories};
    if (!next.remove(k)) next.add(k);
    emit(state.copyWith(categories: next));
  }

  /// Sets the price range.
  void range(double min, double max) => emit(state.copyWith(min: min, max: max));
}
