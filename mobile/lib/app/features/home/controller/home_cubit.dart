import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/shop.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Loads the popular places of Home.
class HomeCubit extends DataCubit<List<Shop>> {
  HomeCubit(this._repo);

  final CatalogRepository _repo;

  @override
  Future<List<Shop>> fetch() => _repo.popularShops();
}
