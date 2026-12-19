import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/utils/mock_delay.dart';

/// Fake sign up.
class SignUpCubit extends Cubit<ButtonPhase> {
  SignUpCubit() : super(ButtonPhase.idle);

  /// Returns an error message, or null on success.
  Future<String?> submit(List<String> fields, String password, String confirm) async {
    if (fields.any((f) => f.trim().isEmpty) || password.isEmpty) return t.auth.fillAll;
    if (password != confirm) return t.auth.passwordsMismatch;
    emit(ButtonPhase.loading);
    await MockDelay.run(() => null);
    emit(ButtonPhase.done);
    await Future<void>.delayed(const Duration(milliseconds: 400));
    emit(ButtonPhase.idle);
    return null;
  }
}
