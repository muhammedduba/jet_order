import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/constants/app_constants.dart';
import 'package:jet_order/app/config/enums/state_status.dart';
import 'package:jet_order/app/config/utils/mock_delay.dart';

/// State of the OTP screen.
class VerificationState extends Equatable {
  const VerificationState({this.code = '', this.secondsLeft = 0, this.status = StateStatus.initial, this.attempt = 0});

  final String code;
  final int secondsLeft;
  final StateStatus status;

  /// Increases on each wrong code, so the view can shake.
  final int attempt;

  VerificationState copyWith({String? code, int? secondsLeft, StateStatus? status, int? attempt}) =>
      VerificationState(code: code ?? this.code, secondsLeft: secondsLeft ?? this.secondsLeft, status: status ?? this.status, attempt: attempt ?? this.attempt);

  @override
  List<Object?> get props => [code, secondsLeft, status, attempt];
}

/// Handles the keypad, the countdown and the fake check.
class VerificationCubit extends Cubit<VerificationState> {
  VerificationCubit() : super(VerificationState(secondsLeft: AppConstants.otpResend.inSeconds)) {
    _start();
  }

  Timer? _timer;

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.secondsLeft <= 0) return _timer?.cancel();
      emit(state.copyWith(secondsLeft: state.secondsLeft - 1));
    });
  }

  /// Adds a digit; the last one triggers the check.
  Future<void> press(int digit) async {
    if (state.code.length >= AppConstants.otpLength || state.status == StateStatus.loading) return;
    final code = '${state.code}$digit';
    emit(state.copyWith(code: code, status: StateStatus.initial));
    if (code.length == AppConstants.otpLength) {
      emit(state.copyWith(status: StateStatus.loading));
      await MockDelay.run(() => null, delay: const Duration(milliseconds: 500));
      if (code == '0000') {
        emit(state.copyWith(code: '', status: StateStatus.failure, attempt: state.attempt + 1));
      } else {
        emit(state.copyWith(status: StateStatus.success));
      }
    }
  }

  /// Removes the last digit.
  void backspace() {
    if (state.code.isEmpty) return;
    emit(state.copyWith(code: state.code.substring(0, state.code.length - 1)));
  }

  /// Sends a new code.
  void resend() {
    emit(state.copyWith(secondsLeft: AppConstants.otpResend.inSeconds, code: ''));
    _start();
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
