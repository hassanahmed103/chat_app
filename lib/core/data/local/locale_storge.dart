import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final localeStorageProvider = NotifierProvider<StorgeController, void>(
  () => throw UnimplementedError(),
);

class StorgeController extends Notifier<void> {
  final SharedPreferences _prefs;
  late final FlutterSecureStorage _storage;

  StorgeController(this._prefs);
  @override
  void build() {
    _storage = FlutterSecureStorage(aOptions: AndroidOptions(resetOnError: true));
  }

  void setPrefs<T>({required String key, required T? value}) {
    if (value is String) {
      _prefs.setString(key, value);
    } else if (value is int) {
      _prefs.setInt(key, value);
    } else if (value is double) {
      _prefs.setDouble(key, value);
    } else if (value is bool) {
      _prefs.setBool(key, value);
    } else if (value is List<String>) {
      _prefs.setStringList(key, value);
    }
  }

  T? getPrefs<T>({required String key}) {
    return _prefs.get(key) as T?;
  }
  Future<void> removePrefs(String key) async {
    await _prefs.remove(key);
  }
  Future<void> setSecured({required String key, required String? value}) async {
    await _storage.write(key: key, value: value);
  }
  Future<String?> getSecured({required String key}) async {
    return await _storage.read(key: key);
  }
  Future<void> deleteSecured(String key) async {
    await _storage.delete(key: key);
  }
}
