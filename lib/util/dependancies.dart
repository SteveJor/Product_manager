import 'dart:developer';

import 'package:equatable/equatable.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:get_it/get_it.dart';
import 'package:logging_flutter/logging_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app/config/environment.dart';
// import '../data/authentication/repository/authentication_data_repository.dart';
// import '../data/authentication/repository/authentication_repository.dart';
// import '../data/authentication/service/local/authentication_db_service.dart';
// import '../data/authentication/service/remote/authentication_api_service.dart';
// import '../data/operation/repository/operation_data_repository.dart';
// import '../data/operation/repository/operation_repository.dart';
// import '../data/operation/service/local/operation_db_service.dart';
// import '../data/operation/service/remote/operation_api_service.dart';
// import '../data/requirement/repository/requirement_data_repository.dart';
// import '../data/requirement/repository/requirement_repository.dart';
// import '../data/requirement/service/local/requirement_db_service.dart';
// import '../data/requirement/service/remote/requirement_api_service_master.dart';
// import '../data/requirement/service/remote/requirement_api_service_tenant.dart';
// import '../data/shared/service/local/secure_storage.dart';
// import '../data/shared/service/local/user_config_service.dart';
// import '../data/shared/service/remote/api_url_current.dart';
// import '../firebase_options.dart';

final getIt = GetIt.instance;

abstract class Dependencies {
  //static final List<IsarCollection> _userDataCollections = [];

  static Future<void> register({
    required Environment environment,
    required bool useMocks,
    required bool isDebugBuild,
  }) async {
    // Environment
    getIt.registerSingleton<Environment>(environment);
    // Equatable (generate toString methods)
    EquatableConfig.stringify = true;
    // Configs
    // // Secure Storage
    // final secureStorage = SecureStorage();
    // getIt.registerSingleton<SecureStorage>(secureStorage);
    // // Shared Preferences
    // final sharedPreferences = await SharedPreferences.getInstance();
    // getIt.registerSingleton<SharedPreferences>(sharedPreferences);
    //
    // final apiUrlCurrent = ApiUrlCurrentKey(sharedPreferences);
    // getIt.registerSingleton<ApiUrlCurrentKey>(apiUrlCurrent);
    //
    // // Repositories
    // getIt.registerSingleton<AuthenticationRepository>(
    //   AuthenticationDataRepository(
    //     AuthenticationApiService(),
    //     AuthenticationDbService(),
    //   ),
    // );
    // getIt.registerSingleton<RequirementRepository>(
    //   RequirementDataRepository(
    //     RequirementApiServiceMaster(),
    //     RequirementDbService(),
    //     RequirementApiServiceTenant(),
    //   ),
    // );
    // getIt.registerSingleton<OperationRepository>(
    //   OperationDataRepository(OperationDbService(), OperationApiService()),
    // );
    //
    // // region Integrations
    // // Firebase
    // await Firebase.initializeApp(
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );
    // Logging
    if (isDebugBuild) {
      Flogger.init();
      Flogger.registerListener((record) => log(record.message));
    } else {
      Flogger.init(config: const FloggerConfig(showDebugLogs: false));
    }
    // // User Configs
    // final userConfig = UserConfigService(sharedPreferences);
    // getIt.registerSingleton<UserConfigService>(userConfig);
    // Analytics tracking
    // final dataCollectionEnabled = await userConfig.isDataCollectionEnabled();
    // TODO: Set the default data collection policy for your app
    // await setDataCollectionEnabled(dataCollectionEnabled ?? true);
    // Shake detector for Console
    if (environment.internal) {
      /*  final shakeDetector = ShakeDetector.autoStart(
        shakeThresholdGravity: 2,
        onPhoneShake: () {
          appRouterAuto.navigate(
            const ConsoleRouter(),
          );
        },
      )..startListening();*/
      // Save logs for console
      // getIt.registerSingleton<ShakeDetector>(shakeDetector);
    }

    // endregion
  }

  /// Dispose all Dependencies
  static Future<void> dispose() async {
    Flogger.i('Disposing dependencies');
    // Close Database
    //Db.instance.close();
    // Stop listening to Shake
    if (getIt.get<Environment>().internal) {
      //getIt.get<ShakeDetector>().stopListening();
    }
  }

  /// Registers user to dependencies
  /// Call this method after registration
  static Future<void> registerUser(String userId, String email) async {
    Flogger.i('Registering user');
    Flogger.d('With id $userId and email $email');
    await Future.wait<dynamic>([]);
  }

  /// Clears all local data
  static Future<void> clearAllLocalData() async {
    Flogger.i('Clearing all local data');
    final preferences = await SharedPreferences.getInstance();
    await Future.wait<dynamic>([
      // Clear user boxes
      // Clearing the whole database won't allow for writing again
      // without closing the app or re-opening boxes
      //..._userDataCollections.map((e) => e.clear()),
      // Secure storage
      // getIt.get<SecureStorage>().deleteAll(),
      // Delete user
      // getIt.get<AuthenticationRepository>().clear(),

      // User Configs
      // getIt.get<UserConfigService>().clear(),
      // Shared Preferences
      preferences.clear(),
    ]);
  }

  /// Enable or Disable Analytics Collection as per GDPR / CCPA compliance
  /// Call this method after requesting GDPR / CCPA permission
  static Future<void> setDataCollectionEnabled(bool enabled) async {
    Flogger.i('Set data collection enabled');
    await Future.wait<dynamic>([]);
  }
}
