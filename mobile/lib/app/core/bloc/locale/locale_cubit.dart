import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jet_order/app/config/i18n/strings.g.dart';
import 'package:jet_order/app/config/storage/app_storage.dart';

/// The app language, saved between launches.
class LocaleCubit extends Cubit<AppLocale> {
  LocaleCubit(this._storage) : super(AppLocale.values.firstWhere((l) => l.languageCode == _storage.localeCode, orElse: () => AppLocale.en)) {
    LocaleSettings.setLocale(state);
  }

  final AppStorage _storage;

  /// Switches the language.
  Future<void> change(AppLocale locale) async {
    await LocaleSettings.setLocale(locale);
    emit(locale);
    await _storage.saveLocaleCode(locale.languageCode);
  }
}
