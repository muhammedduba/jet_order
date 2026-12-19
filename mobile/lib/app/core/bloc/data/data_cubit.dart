import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/enums/state_status.dart';
import 'package:jet_order/app/core/bloc/data/data_state.dart';

/// Base controller for a screen that loads one piece of data.
///
/// Subclasses only say how to [fetch] and, optionally, when the result
/// counts as empty.
abstract class DataCubit<T> extends Cubit<DataState<T>> {
  DataCubit() : super(DataState<T>());

  /// Loads the data.
  Future<T> fetch();

  /// Whether [data] should show the empty layout.
  bool isEmpty(T data) => data is Iterable && data.isEmpty;

  /// Loads (or reloads) the data.
  Future<void> load() async {
    emit(state.copyWith(status: StateStatus.loading));
    try {
      final data = await fetch();
      if (isClosed) return;
      emit(DataState<T>(status: isEmpty(data) ? StateStatus.empty : StateStatus.success, data: data));
    } on Object catch (e) {
      if (isClosed) return;
      emit(state.copyWith(status: StateStatus.failure, error: e));
    }
  }

  /// Replaces the data without a reload.
  void replace(T data) => emit(DataState<T>(status: isEmpty(data) ? StateStatus.empty : StateStatus.success, data: data));
}
