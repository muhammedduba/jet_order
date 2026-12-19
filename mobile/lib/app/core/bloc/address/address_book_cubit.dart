import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/core/data/mock/mock_catalog.dart';
import 'package:jet_order/app/core/data/models/address.dart';

/// App-wide list of saved addresses and the chosen one.
class AddressBookCubit extends Cubit<(List<Address>, String)> {
  AddressBookCubit() : super((MockCatalog.addresses, MockCatalog.addresses.last.id));

  /// The saved addresses.
  List<Address> get addresses => state.$1;

  /// The chosen address.
  Address get selected => state.$1.firstWhere((a) => a.id == state.$2, orElse: () => state.$1.first);

  /// Adds or replaces [address] and selects it.
  void save(Address address) {
    final list = [...state.$1];
    final i = list.indexWhere((a) => a.id == address.id);
    if (i >= 0) {
      list[i] = address;
    } else {
      list.add(address);
    }
    emit((list, address.id));
  }

  /// Removes [id].
  void remove(String id) {
    final list = state.$1.where((a) => a.id != id).toList();
    emit((list, list.any((a) => a.id == state.$2) ? state.$2 : (list.isEmpty ? '' : list.first.id)));
  }

  /// Selects [id].
  void select(String id) => emit((state.$1, id));
}
