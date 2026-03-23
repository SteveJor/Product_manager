import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

import '../../app/config/constants.dart';
import '../../app/config/environment.dart';
// import '../../data/shared/service/local/secure_storage.dart';
// import '../../data/shared/service/remote/interceptors/auth_token_interceptor.dart';
import '../dependancies.dart';

class ConnectivityHelper {
  static Future<bool> isConnected() {
    return Connectivity().checkConnectivity().then((connectivityResult) async {
      if (connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.wifi ||
          connectivityResult == ConnectivityResult.ethernet ||
          connectivityResult == ConnectivityResult.vpn) {
        try {
          final response = await Dio(
            BaseOptions(
              baseUrl: Constants.googleURL,
              connectTimeout: const Duration(seconds: 10),
            ),
          ).get('/');
          if (response.statusCode == 200) return true;
          return false;
        } catch (e) {
          return false;
        }
      }
      return false;
    });
  }

  static Future<bool> isConnectToServerPrimary() {
    return Connectivity().checkConnectivity().then((connectivityResult) async {
      try {
        await Dio(
          BaseOptions(
            baseUrl: getIt<Environment>().apiBaseUrl,
            connectTimeout: const Duration(seconds: 10),
          ),
        ).get('');

        return true;
      } catch (e) {
        if (e is DioException) {
          if (e.response?.statusCode != null && e.response!.statusCode == 403) {
            return true;
          }
        }
        return false;
      }
    });
  }

  // static Future<bool> isConnectToServerPayment() {
  //   return Connectivity().checkConnectivity().then((connectivityResult) async {
  //     try {
  //       await ((Dio(
  //               BaseOptions(
  //                 baseUrl: getIt<Environment>().apiBaseUrl,
  //                 connectTimeout: const Duration(seconds: 10),
  //               ),
  //             ))
  //             ..interceptors.add(
  //               AuthTokenInterceptor(getIt<SecureStorage>().getUserAuthToken()),
  //             ))
  //           .get('/services/payment');
  //       return true;
  //     } catch (e) {
  //       if (e is DioException) {
  //         if (e.response?.statusCode != null && e.response!.statusCode == 403) {
  //           return true;
  //         }
  //       }
  //       return false;
  //     }
  //   });
  // }

  // static Future<bool> isConnectToServerOperation() {
  //   return Connectivity().checkConnectivity().then((connectivityResult) async {
  //     try {
  //       await ((Dio(
  //               BaseOptions(
  //                 baseUrl: getIt<Environment>().apiBaseUrl,
  //                 connectTimeout: const Duration(seconds: 10),
  //               ),
  //             ))
  //             ..interceptors.add(
  //               AuthTokenInterceptor(getIt<SecureStorage>().getUserAuthToken()),
  //             ))
  //           .get('/services/gateway');
  //       return true;
  //     } catch (e) {
  //       if (e is DioException) {
  //         if (e.response?.statusCode != null && e.response!.statusCode == 403) {
  //           return true;
  //         }
  //       }
  //       return false;
  //     }
  //   });
  // }

  static Stream<bool> onIsConnectedChanged() {
    return Connectivity().onConnectivityChanged.map(
      (connectivityResult) =>
          connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.wifi,
    );
  }
}
