import 'package:shared_preferences/shared_preferences.dart';

/// The only gateway to shared_preferences in the app.
class AppStorage {
  AppStorage(this._prefs);

  final SharedPreferences _prefs;

  static const String _localeKey = 'locale';
  static const String _themeKey = 'theme_mode';

  /// Creates the storage. Call once during bootstrap.
  static Future<AppStorage> create() async => AppStorage(await SharedPreferences.getInstance());

  /// The saved language code, if any.
  String? get localeCode => _prefs.getString(_localeKey);

  /// Saves the language code.
  Future<void> saveLocaleCode(String code) => _prefs.setString(_localeKey, code);

  /// The saved theme mode name, if any.
  String? get themeMode => _prefs.getString(_themeKey);

  /// Saves the theme mode name.
  Future<void> saveThemeMode(String mode) => _prefs.setString(_themeKey, mode);
}
