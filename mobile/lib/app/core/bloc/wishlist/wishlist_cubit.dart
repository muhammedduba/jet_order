import 'package:flutter_bloc/flutter_bloc.dart';

/// App-wide set of liked product ids.
class WishlistCubit extends Cubit<Set<String>> {
  WishlistCubit() : super(const {'jiuniang', 'chrysanthemum', 'coconut', 'soybean', 'limeade', 'melon', 'blueberries', 'chechil', 'motal', 'mbp13', 'mbpm1'});

  /// Likes or unlikes [id].
  void toggle(String id) {
    final next = {...state};
    if (!next.remove(id)) next.add(id);
    emit(next);
  }
}
