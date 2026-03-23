import 'package:logging_flutter/logging_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../remote/api_url_current.dart';

class Sp {
  // Singleton
  Sp._privateConstructor();
  static final Sp instance = Sp._privateConstructor();

  static SharedPreferences? _prefs;

  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      Flogger.i('✅ SharedPreferences initialisé.');
    } catch (e) {
      Flogger.e('❌ Erreur initialisation SharedPreferences: $e');
    }
  }

  SharedPreferences get prefs {
    if (_prefs == null) {
      throw Exception(
        'SharedPreferences non initialisé — appelle Sp.instance.init() avant.',
      );
    }
    return _prefs!;
  }

  ApiUrlCurrentKey get api => ApiUrlCurrentKey(prefs);

  Future<void> clear() async {
    try {
      await prefs.clear();
      await prefs.reload();
      Flogger.i('🧹 SharedPreferences vidées.');
    } catch (e) {
      Flogger.e('❌ Erreur clear SharedPreferences: $e');
    }
  }

  Future<void> resetAppData() async {
    await api.setUserLang(apiUrl: '');
    await api.setApiUrl(apiUrl: '');
    await api.setApiTenant(apiUrl: '');
    await api.setKLexicon(apiUrl: '');
    await api.setSecureAccount(apiUrl: '');
    await api.setPhoneCredential(apiUrl: '');
    Flogger.i('🔄 Données SharedPreferences réinitialisées.');
  }
}
