import 'dart:async';
import 'dart:io';

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:product_manager/util/dependancies.dart';
// import 'package:toke/screens/shared/service/firebase/firebase_service.dart';
// import 'package:toke/util/dependancies.dart';

import 'app/config/environment.dart';
// import 'data/shared/service/remote/interceptors/myHttpOverrides.dart';
// import 'firebase_options.dart';
import 'main_shared.dart';

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   print(
//     'Notification en arrière-plan: titre - ${message.notification?.title}, corps - ${message.notification?.body}',
//   );
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
// }

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await FirebaseService.initializeFirebase();
  // HttpOverrides.global = MyHttpOverrides();
  // Register Dependencies
  await Dependencies.register(
    environment: Environment.production(),
    useMocks: false,
    isDebugBuild: kDebugMode,
  );
  // initialization of firebase
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // // Set the background messaging handler early on, as a named top-level function
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await mainShared();
}
