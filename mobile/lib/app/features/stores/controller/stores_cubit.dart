import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Loads the followed stores.
class StoresCubit extends DataCubit<List<Shop>> {
  StoresCubit(this._repo);

  final CatalogRepository _repo;

  @override
  Future<List<Shop>> fetch() => _repo.followedShops();
}
