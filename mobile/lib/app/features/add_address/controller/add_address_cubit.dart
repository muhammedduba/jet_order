import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/layouts/buttons/primary_button.dart';
import 'package:jet_order/app/config/utils/mock_delay.dart';
import 'package:jet_order/app/core/data/models/address.dart';

/// Fake save of an address.
class AddAddressCubit extends Cubit<ButtonPhase> {
  AddAddressCubit() : super(ButtonPhase.idle);

  /// Saves; returns null when the label or line is empty.
  Future<Address?> save({required String label, required String line, String? id}) async {
    if (label.trim().isEmpty || line.trim().isEmpty) return null;
    emit(ButtonPhase.loading);
    await MockDelay.run(() => null, delay: const Duration(milliseconds: 500));
    emit(ButtonPhase.done);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return Address(id: id ?? DateTime.now().microsecondsSinceEpoch.toString(), label: label.trim(), line: line.trim());
  }
}
