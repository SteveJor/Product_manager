// import 'package:flutter/services.dart';
// import 'package:local_auth/local_auth.dart';
//
// class LocalAuthService {
//   LocalAuthentication auth = LocalAuthentication();
//
//   Future<List<BiometricType>> getAvailableBiometrics() async {
//     late List<BiometricType> availableBiometrics;
//     try {
//       availableBiometrics = await auth.getAvailableBiometrics();
//     } on PlatformException catch (e) {
//       availableBiometrics = <BiometricType>[];
//     }
//
//     return availableBiometrics;
//   }
//
//   Future<bool> checkBiometrics() async {
//     late bool canCheckBiometrics;
//     try {
//       canCheckBiometrics = await auth.canCheckBiometrics;
//     } on PlatformException catch (e) {
//       canCheckBiometrics = false;
//     }
//
//     return canCheckBiometrics;
//   }
//
//   Future<bool> authenticate() async {
//     bool authenticated = false;
//     try {
//       authenticated = await auth.authenticate(
//         localizedReason: 'Let OS determine authentication method',
//         options: const AuthenticationOptions(
//           stickyAuth: true,
//         ),
//       );
//     } on PlatformException catch (e) {
//       print(e);
//     }
//
//     return authenticated;
//   }
//
//   Future<bool> authenticateWithBiometrics() async {
//     bool authenticated = false;
//     try {
//       authenticated = await auth.authenticate(
//         localizedReason:
//             'Scan your fingerprint (or face or whatever) to authenticate',
//         options: const AuthenticationOptions(
//           stickyAuth: true,
//           biometricOnly: true,
//         ),
//       );
//     } on PlatformException catch (e) {
//       print(e);
//     }
//
//     return authenticated;
//   }
// }
