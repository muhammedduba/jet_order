import 'package:jet_order/app/core/bloc/data/data_cubit.dart';
import 'package:jet_order/app/core/data/repositories/catalog_repository.dart';

/// Recent searches, removable one by one.
class SearchCubit extends DataCubit<List<String>> {
  SearchCubit(this._repo);

  final CatalogRepository _repo;

  @override
  Future<List<String>> fetch() => _repo.recentSearches();

  /// Removes a word.
  void remove(String word) => replace([...?state.data]..remove(word));

  /// Puts [word] first.
  void remember(String word) {
    if (word.trim().isEmpty) return;
    replace([word.trim(), ...?state.data?.where((w) => w != word.trim())]);
  }
}
