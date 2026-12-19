import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/models/wallet_transaction.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Loads wallet movements.
class WalletCubit extends DataCubit<List<WalletTransaction>> {
  WalletCubit(this._repo);

  final CatalogRepository _repo;

  /// Balance shown at the top.
  static const double balance = 214.52;

  /// Deposited this period.
  static const double deposited = 12.7;

  /// Withdrawn this period.
  static const double withdrawn = 80.3;

  @override
  Future<List<WalletTransaction>> fetch() => _repo.transactions();
}
