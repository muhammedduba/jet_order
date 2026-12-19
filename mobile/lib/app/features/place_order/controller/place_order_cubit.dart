import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/utils/mock_delay.dart';

/// Payment methods of Figma `place order`.
enum PaymentMethod { cash, visa, zain, wallet }

/// Choices on the Complete order page.
class PlaceOrderState extends Equatable {
  const PlaceOrderState({this.method = PaymentMethod.cash, this.phase = ButtonPhase.idle, this.placed = 0});

  final PaymentMethod method;
  final ButtonPhase phase;

  /// Increases when an order is placed (fires the confetti).
  final int placed;

  PlaceOrderState copyWith({PaymentMethod? method, ButtonPhase? phase, int? placed}) =>
      PlaceOrderState(method: method ?? this.method, phase: phase ?? this.phase, placed: placed ?? this.placed);

  @override
  List<Object?> get props => [method, phase, placed];
}

/// Fake checkout.
class PlaceOrderCubit extends Cubit<PlaceOrderState> {
  PlaceOrderCubit() : super(const PlaceOrderState());

  /// Picks a payment method.
  void pick(PaymentMethod m) => emit(state.copyWith(method: m));

  /// Places the order.
  Future<void> place() async {
    emit(state.copyWith(phase: ButtonPhase.loading));
    await MockDelay.run(() => null, delay: const Duration(milliseconds: 1100));
    emit(state.copyWith(phase: ButtonPhase.done, placed: state.placed + 1));
  }
}
