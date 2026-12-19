import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Loads the places of one category.
class CategoryCubit extends DataCubit<List<Shop>> {
  CategoryCubit(this._repo, this.kind);

  final CatalogRepository _repo;

  /// The category.
  final ShopKind kind;

  @override
  Future<List<Shop>> fetch() => _repo.shopsOf(kind);
}
