// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:logging_flutter/logging_flutter.dart';
// import 'package:toke/data/requirement/model/contact.dart';
// import 'package:toke/data/requirement/service/local/db/user_db.dart';
//
// import 'package:toke/screens/home/view/main_sections/home_page.dart';
// import '../../app/config/colors.dart';
// import '../../app/resources/assets.dart';
// // import '../authentication/view/security-pin.dart';
// import '../home/bloc/operation_bloc.dart' show OperationBloc;
// import '../home/bloc/operation_event.dart'
//     show RequestSelectedPermissions, LoadPermissions;
// import '../home/bloc/operation_state.dart';
// import '../shared/widget/footer.dart';
//
// class PermissionsRequest extends StatefulWidget {
//   const PermissionsRequest({super.key});
//
//   static Route<void> route() {
//     return MaterialPageRoute<void>(builder: (_) => const PermissionsRequest());
//   }
//
//   @override
//   State<PermissionsRequest> createState() => _PermissionsRequestState();
// }
//
// class _PermissionsRequestState extends State<PermissionsRequest> {
//   bool _isLoading = false;
//   bool _allGranted = false;
//
//   @override
//   void initState() {
//     super.initState();
//     // Charger les permissions existantes dès le démarrage
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<OperationBloc>().add(LoadPermissions());
//     });
//   }
//
//   Future<void> _onPermissionValidated() async {
//     setState(() {
//       _isLoading = true;
//     });
//
//     // 🔁 Demander les permissions via le bloc
//     context.read<OperationBloc>().add(RequestSelectedPermissions());
//
//     Flogger.i("Demande de permissions lancée...");
//   }
//
//   void _navigateToSecurityPin() {
//     // Navigator.of(context).pushAndRemoveUntil(
//     //   MaterialPageRoute(builder: (_) => HomePage()),
//     //   (route) => false,
//     // );
//   }
//
//   // void _navigateToQRScanner() {
//   //   Navigator.of(context).pushAndRemoveUntil(
//   //     MaterialPageRoute(builder: (_) => const QRScannerPage()),
//   //         (route) => false,
//   //   );
//   // }
//
//   /// Récupère le premier utilisateur (s'il existe)
//   // Future<UserDb?> getFirstUser() async {
//   //   final db = await Db.instance.database;
//   //   final result = await db.query(UserDBA.data, limit: 1);
//   //   if (result.isNotEmpty) {
//   //     final userDba = UserDBA(user: UserDb.empty());
//   //     return await userDba.toObject(result.first);
//   //   }
//   //   return null;
//   // }
//
//   void _navigateToNext() async {
//     Flogger.i("Navigation après validation des permissions...");
//     // await Db.instance.database;
//     // final UserDb? userDb = await getFirstUser();
//
//     // if (userDb != null) {
//     _navigateToSecurityPin();
//     // } else {
//     //   _navigateToQRScanner();
//     // }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: ColorsApp.surface,
//         body: BlocConsumer<OperationBloc, OperationState>(
//           listener: (context, state) {
//             if (state is PermissionRequestSuccess ||
//                 state is PermissionLoaded) {
//               final requiredPermissions = _getPermissionsFromState(
//                 state,
//               ).where((p) => p.isRequired);
//               final allGranted = requiredPermissions.every((p) => p.isGranted);
//
//               if (allGranted) {
//                 setState(() {
//                   _isLoading = false;
//                   _allGranted = true;
//                 });
//
//                 // Navigue après 3 secondes
//                 Future.delayed(const Duration(seconds: 3), _navigateToNext);
//               } else {
//                 setState(() {
//                   _isLoading = false;
//                   _allGranted = false;
//                 });
//               }
//             }
//
//             if (state is PermissionError) {
//               setState(() => _isLoading = false);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Erreur: ${state.message}')),
//               );
//             }
//           },
//           builder: (context, state) {
//             final permissions = _getPermissionsFromState(state);
//
//             return SingleChildScrollView(
//               child: Stack(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(20),
//                     child: Column(
//                       children: [
//                         SizedBox(height: 52.h),
//
//                         Center(child: Image.asset(Assets.map, height: 150.h)),
//
//                         SizedBox(height: 12.h),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 16),
//                           child: Text(
//                             'Pour garantir le bon fonctionnement de l\'application, '
//                             'les permissions suivantes sont requises :',
//                             style: TextStyle(fontSize: 14.sp),
//                           ),
//                         ),
//
//                         SizedBox(height: 20.h),
//
//                         _buildFeatureItem(
//                           icon: Icons.qr_code_scanner,
//                           title: 'Caméra',
//                           description: 'Nécessaire pour scanner les QR codes.',
//                         ),
//                         SizedBox(height: 16.h),
//                         _buildFeatureItem(
//                           icon: Icons.location_on,
//                           title: 'Localisation',
//                           description:
//                               'Requise pour la géolocalisation même en arrière-plan.',
//                         ),
//
//                         SizedBox(height: 30.h),
//
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 16),
//                           child: SizedBox(
//                             width: double.infinity,
//                             child: ElevatedButton(
//                               onPressed: _isLoading
//                                   ? null
//                                   : _onPermissionValidated,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: ColorsApp.primary,
//                               ),
//                               child: _isLoading
//                                   ? const SizedBox(
//                                       width: 24,
//                                       height: 24,
//                                       child: CircularProgressIndicator(
//                                         color: Colors.white,
//                                         strokeWidth: 2,
//                                       ),
//                                     )
//                                   : Text(
//                                       _allGranted
//                                           ? 'Merci pour votre confiance 🙏'
//                                           : 'Autoriser les permissions',
//                                       style: TextStyle(
//                                         fontSize: 16.sp,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ),
//
//                         SizedBox(height: 20.h),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//         bottomNavigationBar: const Footer(isPrimary: false),
//       ),
//     );
//   }
//
//   /// Utilitaire : extrait la liste des permissions du state
//   List<dynamic> _getPermissionsFromState(OperationState state) {
//     if (state is PermissionLoaded) return state.permissions;
//     if (state is PermissionRequestSuccess) return state.permissions;
//     return [];
//   }
//
//   /// Affiche une ligne d'information (icône, titre, description)
//   Widget _buildFeatureItem({
//     required IconData icon,
//     required String title,
//     required String description,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           Icon(icon, size: 28),
//           SizedBox(width: 12.w),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 Text(
//                   description,
//                   style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
