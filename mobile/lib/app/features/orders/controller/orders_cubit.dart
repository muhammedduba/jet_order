import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/order.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Loads the user's orders.
class OrdersCubit extends DataCubit<List<Order>> {
  OrdersCubit(this._repo);

  final CatalogRepository _repo;

  @override
  Future<List<Order>> fetch() => _repo.orders();
}
