import 'package:equatable/equatable.dart';
import 'package:jet_order/app/config/enums/state_status.dart';

/// State shared by every screen that loads one piece of data.
class DataState<T> extends Equatable {
  const DataState({this.status = StateStatus.initial, this.data, this.error});

  final StateStatus status;
  final T? data;
  final Object? error;

  /// Returns a copy with new values.
  DataState<T> copyWith({StateStatus? status, T? data, Object? error}) => DataState<T>(status: status ?? this.status, data: data ?? this.data, error: error);

  @override
  List<Object?> get props => [status, data, error];
}
