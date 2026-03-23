import 'package:shared_preferences/shared_preferences.dart';

class ApiUrlCurrentKey {
  final SharedPreferences _sharedPreferences;

  ApiUrlCurrentKey(this._sharedPreferences);

  static const _kApiUrl = 'apiUrl';
  static const _kApiTenant = 'apiTenant';
  static const _kLexicon = 'lexicon';
  static const _kSecureAccount = 'secureAccount';
  static const _kIsPhoneSecure = 'isPhoneSecure';
  static const _kIsTimeTable = 'isTimeTable';
  static const _kUserLang = 'userLang';
  static const _kDevice = 'device';

  Future<String?> getDevice() async {
    return _sharedPreferences.getString(_kDevice);
  }

  Future<void> setDevice({required String apiUrl}) async {
    _sharedPreferences.setString(_kDevice, apiUrl);
  }

  Future<String?> getTimeTable() async {
    return _sharedPreferences.getString(_kIsTimeTable);
  }

  Future<void> setTimeTable({required String apiUrl}) async {
    _sharedPreferences.setString(_kIsTimeTable, apiUrl);
  }

  Future<String?> getPhoneCredential() async {
    return _sharedPreferences.getString(_kIsPhoneSecure);
  }

  Future<String?> getUserLang() async {
    return _sharedPreferences.getString(_kUserLang);
  }

  Future<void> setPhoneCredential({required String apiUrl}) async {
    _sharedPreferences.setString(_kIsPhoneSecure, apiUrl);
  }

  Future<void> setUserLang({required String apiUrl}) async {
    _sharedPreferences.setString(_kUserLang, apiUrl);
  }

  Future<String?> getSecureAccount() async {
    return _sharedPreferences.getString(_kSecureAccount);
  }

  Future<void> setSecureAccount({required String apiUrl}) async {
    _sharedPreferences.setString(_kSecureAccount, apiUrl);
  }

  Future<String?> getKLexicon() async {
    return _sharedPreferences.getString(_kLexicon);
  }

  Future<void> setKLexicon({required String apiUrl}) async {
    _sharedPreferences.setString(_kLexicon, apiUrl);
  }

  Future<String?> getApiUrl() async {
    return _sharedPreferences.getString(_kApiUrl);
  }

  Future<void> setApiUrl({required String apiUrl}) async {
    _sharedPreferences.setString(_kApiUrl, apiUrl);
  }

  Future<String?> getApiTenant() async {
    return _sharedPreferences.getString(_kApiTenant);
  }

  Future<void> setApiTenant({required String apiUrl}) async {
    _sharedPreferences.setString(_kApiTenant, apiUrl);
  }

  Future<void> clear() async {
    await Future.wait([_sharedPreferences.clear()]);
  }
}
