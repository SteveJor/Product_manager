// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../app/config/colors.dart';
// import '../../app/resources/assets.dart';
// import '../../data/operation/service/app_initialisation.dart';
// import '../../data/requirement/model/user.dart';
// import '../../data/requirement/service/local/db/surveillance_area_db.dart' show SurveillanceAreaDb;
// import '../authentication/view/setup-pin.dart';
// import '../shared/widget/footer.dart';
// import 'dart:math' as math;


// late AppInitialisation appInitialisation;
// late SurveillanceAreaDb surveillanceAreaDb;
// class InitialConfig extends StatefulWidget {
//   final Map<String, dynamic> qrData;
//   const InitialConfig({super.key, required this.qrData});


//   static Route<void> route() {
//     return MaterialPageRoute<void>(
//       builder: (_) => const InitialConfig(qrData: {}),
//     );
//   }

//   @override
//   State<InitialConfig> createState() => _InitialConfigState();
// }

// class _InitialConfigState extends State<InitialConfig> with SingleTickerProviderStateMixin {
//   bool _isLoading = true;
//   late final AnimationController _controller;
//   Timer? _nextPageTimer;

//   User user = User(employeeCode: "reeefsreee", pinCode: "", deviceId: "", contact: Contact());
//   @override
//   void initState() {
//     super.initState();

//     init();
//   }

//   @override
//   void dispose() {
//     _controller.dispose(); // Nettoie le contrôleur quand le widget est supprimé
//     _nextPageTimer?.cancel();
//     super.dispose();
//   }

//   /// Fonction principale d'initialisation
//   Future<void> init() async {
//     setState(() => _isLoading = true);

//     _controller = AnimationController(
//       duration: const Duration(seconds: 2),
//       vsync: this,
//     )..repeat(); // Répète l’animation à l’infini

//     appInitialisation = AppInitialisation(jsonQrCodeData: widget.qrData);
//     await appInitialisation.saveCacheDatas();

//     final zoneData = widget.qrData["zones"];
//     final points = zoneData["points"];

//     surveillanceAreaDb = SurveillanceAreaDb(
//       id: 0,
//       name: zoneData["name"],
//       position1: "${points["point1"]["lat"]},${points["point1"]["lon"]}",
//       position2: "${points["point2"]["lat"]},${points["point2"]["lon"]}",
//       position3: "${points["point3"]["lat"]},${points["point3"]["lon"]}",
//       position4: "${points["point4"]["lat"]},${points["point4"]["lon"]}",
//     );
//     await appInitialisation.saveSurveillanceArea(surveillanceAreaDb);

//     await Future.delayed(const Duration(seconds: 3)); // Simulation
//     setState(() => _isLoading = false);
//   }

//   @override
//   Widget build(BuildContext context) {
//     ScreenUtil.init(
//       context,
//       minTextAdapt: true,
//       splitScreenMode: true,
//     );

//     return SafeArea(
//       child: Scaffold(
//         body: Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12.w),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Logo principal
//               Center(child: Container(
//                 decoration: BoxDecoration(
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.primary.withOpacity(0.3),
//                       blurRadius: 15,
//                       offset: const Offset(0, 5),
//                     ),
//                   ],
//                 ),
//                 child: Image.asset(Assets.logo, height: 80),
//               )
//               ),
//               SizedBox(height: 24.h),
//               // 🖼️ Espace image/logo
//               if (_isLoading) AnimatedBuilder(
//                 animation: _controller,
//                 child: Image.asset(Assets.initialConfig, width: 180), // ton image ici
//                 builder: (context, child) {
//                   return Transform.rotate(
//                     angle: _controller.value * 2 * math.pi, // rotation de 360°
//                     child: child,
//                   );
//                 },
//               ),
//               SizedBox(height: 24.h),
//               // 🧾 Texte d'information
//               Text(
//                 _isLoading
//                     ? "Configuration initiale en cours...\nVeuillez patienter un instant."
//                     : "Configuration initiale terminée !",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w500),
//               ),
//               SizedBox(height: 96.h),

//               // ✅ Bouton "Continuer" une fois prêt
//               if (!_isLoading)
//                 SizedBox(
//                   width:double.infinity,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.of(context).pushAndRemoveUntil(
//                         MaterialPageRoute(builder: (_) => SetupPin(user: user,)),
//                             (route) => false,
//                       );
//                     },
//                     child: const Text("Configurons Votre Code PIN"),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//         bottomNavigationBar: const Footer(isPrimary: false),
//       ),
//     );
//   }
// }
