import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/product.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Searches products and stores.
class SearchResultsCubit extends DataCubit<(List<Product>, List<Shop>)> {
  SearchResultsCubit(this._repo, this.query);

  final CatalogRepository _repo;

  /// Current query.
  String query;

  @override
  Future<(List<Product>, List<Shop>)> fetch() => _repo.search(query);

  @override
  bool isEmpty((List<Product>, List<Shop>) data) => data.$1.isEmpty && data.$2.isEmpty;

  /// Runs a new search.
  Future<void> searchFor(String q) {
    query = q;
    return load();
  }
}
