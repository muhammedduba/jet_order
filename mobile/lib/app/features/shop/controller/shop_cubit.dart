import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Loads one shop with its sections.
class ShopCubit extends DataCubit<Shop> {
  ShopCubit(this._repo, this.id);

  final CatalogRepository _repo;

  /// Shop id.
  final String id;

  @override
  Future<Shop> fetch() => _repo.shop(id);

  @override
  bool isEmpty(Shop data) => false;
}
