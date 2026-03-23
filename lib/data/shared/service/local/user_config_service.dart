import 'package:shared_preferences/shared_preferences.dart';

/// Use this class to store simple key-value preferences
/// that will only be persisted locally during the user session
class UserConfigService {
  const UserConfigService(this._sharedPreferences);
  final SharedPreferences _sharedPreferences;

  static const String _kDataCollectionEnabledKey = 'dataCollectionEnabled';

  Future<bool?> isDataCollectionEnabled() async {
    return _sharedPreferences.getBool(_kDataCollectionEnabledKey);
  }

  Future<void> saveDataCollectionEnabled({required bool isEnabled}) async {
    await _sharedPreferences.setBool(_kDataCollectionEnabledKey, isEnabled);
  }

  Future<void> clear() async {
    await Future.wait([_sharedPreferences.remove(_kDataCollectionEnabledKey)]);
  }
}
