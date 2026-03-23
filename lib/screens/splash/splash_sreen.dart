import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:logging_flutter/logging_flutter.dart';
import 'package:product_manager/app/navigation/router/app_router.dart';
import 'package:product_manager/screens/home/view/main_sections/home_page.dart';

import '../../app/config/colors.dart';
import '../../app/l10n/bloc/language_bloc.dart';
import '../../app/l10n/l10n.dart';
import '../../app/resources/assets.dart';
import '../../data/shared/service/local/db.dart';
import '../../util/helpers/connectivity_helper.dart';
import '../shared/widget/footer.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const Splash());
  }

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with TickerProviderStateMixin {
  late AnimationController _logoController;
  late Animation<double> _logoAnimation;
  String? language;
  bool isLoading = false;
  bool onPrimary = true;
  Timer? _nextPageTimer;
  String status = "";
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: ColorsApp.surface,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: ColorsApp.surface,
        systemNavigationBarIconBrightness:
            Brightness.dark, // ou Brightness.dark
      ),
    );
    _initializeAnimations();
    _startAnimationSequence();
    init();
  }

  Future<void> init() async {
    setState(() => isLoading = true);
    try {
      // Étape 1 : Langue
      language = context.read<LanguageBloc>().state.locale.languageCode;
      Flogger.i('----- SPLASH SCREEN -----');

      // Étape 2 : Base de données
      await Db.instance.database;
      Flogger.i('INITIALISATION DE LA BD : OK');

      // Étape 3 : Données critiques
      await _initRequirements();
      _navigateTo(HomePage());
    } catch (e, s) {
      if (!mounted) return;
      Flogger.e('Erreur init globale : $e', stackTrace: s);
      // }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _initRequirements() async {
    // final subdomain = await userConfigService.getSubdomain();
    // try {
    //   // await getIt<RequirementRepository>().getHealthApi();
    //   if (subdomain != null && subdomain.isNotEmpty) {
    //     await requirementRepository.saveRolesApi();
    //   }
    //   await requirementRepository.saveCurrencyApi();
    //   await requirementRepository.saveCountryApi();
    //   await requirementRepository.saveLanguageApi();
    //   Flogger.i('Requirements chargés : OK');
    // } catch (e) {
    //   throw Exception("requirement_error:$e");
    // }
  }

  void _navigateTo(Widget page) {
    Navigator.of(
      context,
    ).pushAndRemoveUntil(AppRouter.createRoute(page), (route) => false);
  }

  void _initializeAnimations() {
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _logoAnimation = CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    );
  }

  void _startAnimationSequence() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _logoController.forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    _nextPageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, minTextAdapt: true, splitScreenMode: true);

    return Scaffold(
      backgroundColor: ColorsApp.surface,
      body: Stack(
        children: [
          /// Logo centré
          // Center(
          //   child: Column(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     children: [
          //       ScaleTransition(
          //         scale: _logoAnimation,
          //         child: Image.asset(Assets.logo, width: 170.w),
          //       ),
          //       const SizedBox(height: 80),
          //     ],
          //   ),
          // ),

          /// Footer + loader
          Positioned(
            bottom: 0,
            right: 0,
            left: 0,
            child: Column(
              children: [
                if (isLoading) ...[
                  Text(
                    context.l10n.loadingData,
                    style: const TextStyle(color: ColorsApp.primary),
                  ),
                  const SizedBox(height: 10),
                  const SpinKitFadingCircle(color: ColorsApp.primary),
                  const SizedBox(height: 10),
                ],
                const Footer(isPrimary: true),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
