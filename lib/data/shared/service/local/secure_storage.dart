import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../util/dependancies.dart';

/// Use this class to store sensitive user-data
/// that will only be persisted locally during the user session
class SecureStorage {
  final FlutterSecureStorage _flutterSecureStorage = const FlutterSecureStorage(
    iOptions: IOSOptions(accessibility: KeychainAccessibility.first_unlock),
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  final options = const IOSOptions(
    accessibility: KeychainAccessibility.first_unlock,
  );
  static const _kUserId = 'userId';
  static const _kUserAuthToken = 'userAuthToken';
  static const _kUserName = 'userName'; // TOKEN-UNIQUEID
  static const _kPassword = 'password'; // password
  static const _kActive = 'active'; // active
  static const _kVersion = 'version'; // version
  static const _kPin = 'pin'; // pin
  static const _kMerchantCode = 'merchant'; // merchant

  // region User
  Future<String?> getUserId() async {
    return _flutterSecureStorage.read(key: _kUserId, iOptions: options);
  }

  Future<void> saveUserId(String id) async {
    await _flutterSecureStorage.write(
      key: _kUserId,
      value: id,
      iOptions: options,
    );
  }

  Future<String?> getUserAuthToken() async {
    try {
      if (Platform.isIOS) {
        return getIt<SharedPreferences>().getString(_kUserAuthToken);
      }
      return _flutterSecureStorage.read(
        key: _kUserAuthToken,
        iOptions: options,
      );
    } catch (e) {
      return getIt<SharedPreferences>().getString(_kUserAuthToken);
    }
  }

  Future<String?> getVersionApp() async {
    return _flutterSecureStorage.read(key: _kVersion, iOptions: options);
  }

  Future<void> saveUserAuthToken(String token) async {
    try {
      if (Platform.isIOS) {
        await getIt<SharedPreferences>().setString(_kUserAuthToken, token);
        return;
      }
      await _flutterSecureStorage.write(
        key: _kUserAuthToken,
        value: token,
        iOptions: options,
      );
    } catch (e) {
      await getIt<SharedPreferences>().setString(_kUserAuthToken, token);
    }
  }

  Future<void> saveVersionApp(String version) async {
    await _flutterSecureStorage.write(
      key: _kVersion,
      value: version,
      iOptions: options,
    );
  }

  Future<void> savePin(int pin) async {
    if (Platform.isIOS) {
      await getIt<SharedPreferences>().setString(_kPin, pin.toString());
      return;
    }
    await _flutterSecureStorage.write(
      key: _kPin,
      value: pin.toString(),
      iOptions: options,
    );
  }

  Future<String?> getUserName() async {
    return _flutterSecureStorage.read(key: _kUserName, iOptions: options);
  }

  Future<void> saveUserName(String token, String uniqueId) async {
    await _flutterSecureStorage.write(
      key: _kUserName,
      value: '$token-$uniqueId',
      iOptions: options,
    );
  }

  Future<void> saveActiveAccount(bool active) async {
    await _flutterSecureStorage.write(
      key: _kActive,
      value: active.toString(),
      iOptions: options,
    );
  }

  Future<String?> getPassWord() async {
    return _flutterSecureStorage.read(key: _kPassword, iOptions: options);
  }

  Future<String?> getPin() async {
    if (Platform.isIOS) {
      return getIt<SharedPreferences>().getString(_kPin);
    }
    return _flutterSecureStorage.read(key: _kPin, iOptions: options);
  }

  Future<String?> getActiveAccount() async {
    return _flutterSecureStorage.read(key: _kActive, iOptions: options);
  }

  Future<void> savePassWord(String passWord) async {
    await _flutterSecureStorage.write(
      key: _kPassword,
      value: passWord,
      iOptions: options,
    );
  }

  Future<String?> getCredential() async {
    String? userName = await getUserName();
    if (userName == null) {
      return null;
    }
    String? passWord = await getPassWord();
    if (passWord == null) {
      return null;
    }
    String credentials = '$userName:$passWord';
    Codec<String, String> stringToBase64Url = utf8.fuse(base64Url);
    return stringToBase64Url.encode(credentials);
  }

  Future<void> saveMerchantCode(int code) async {
    try {
      if (Platform.isIOS) {
        await getIt<SharedPreferences>().setString(
          _kMerchantCode,
          code.toString(),
        );
        return;
      }
      await _flutterSecureStorage.write(
        key: _kMerchantCode,
        value: code.toString(),
        iOptions: options,
      );
    } catch (e) {
      await getIt<SharedPreferences>().setInt(_kMerchantCode, code);
    }
  }

  Future<String?> getMerchantCode() async {
    try {
      if (Platform.isIOS) {
        return getIt<SharedPreferences>().getString(_kMerchantCode);
      }
      return _flutterSecureStorage.read(key: _kMerchantCode, iOptions: options);
    } catch (e) {
      return getIt<SharedPreferences>().getString(_kMerchantCode);
    }
  }

  // endregion

  Future<void> deleteAll() async {
    try {
      await _flutterSecureStorage.deleteAll(iOptions: options);
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }
}
