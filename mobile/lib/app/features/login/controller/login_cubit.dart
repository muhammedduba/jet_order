import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/utils/mock_delay.dart';

/// Fake sign in: waits, then succeeds.
class LoginCubit extends Cubit<ButtonPhase> {
  LoginCubit() : super(ButtonPhase.idle);

  /// Signs in. Returns false when a field is empty.
  Future<bool> submit({required String email, required String password}) async {
    if (email.trim().isEmpty || password.isEmpty) return false;
    emit(ButtonPhase.loading);
    await MockDelay.run(() => null);
    emit(ButtonPhase.done);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    return true;
  }
}
