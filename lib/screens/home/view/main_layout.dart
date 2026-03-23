import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../app/config/colors.dart';
import 'main_sections/home_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key, this.selectedIndex}) : super(key: key);
  final int? selectedIndex;

  static Route<void> route() {
    return MaterialPageRoute<void>(builder: (_) => const MainLayout());
  }

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> with TickerProviderStateMixin {
  late AnimationController _navigationController;
  late AnimationController _pulseController;

  int selectedIndex = 0;

  // Liste des pages
  final List<Widget> _pages = [const HomePage()];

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

    _navigationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _navigationController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _onNavigationTap(int index) {
    if (selectedIndex != index) {
      setState(() {
        selectedIndex = index;
      });

      _navigationController.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsApp.surface,
      body: IndexedStack(
        index: widget.selectedIndex ?? selectedIndex,
        children: _pages,
      ),

      // ✅ BottomAppBar avec encoche
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: ColorsApp.surfaceVariant.withOpacity(
                0.2,
              ), // couleur de la bordure
              width: 1, // épaisseur
            ),
          ),
        ),
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(), // crée l'encoche
          notchMargin: 5, // marge autour du bouton
          color: ColorsApp.surface,
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: Row(
            children: [
              Expanded(
                child: _buildNavItem("assets/icons/home.svg", 0, 'Accueil'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(String icon, int index, String label) {
    bool isSelected = selectedIndex == index;
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      focusColor: Colors.transparent,
      onTap: () => _onNavigationTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOutBack,
        // decoration: BoxDecoration(color: applyOpacity(ColorsApp.primary, 90)),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.3 : 1.0,
              duration: const Duration(milliseconds: 100),
              curve: Curves.easeInCirc,
              child: isSelected
                  ? Container(
                      padding: EdgeInsets.symmetric(vertical: 3),
                      decoration: BoxDecoration(
                        // color: applyOpacity(ColorsApp.primary, 90),
                        borderRadius: BorderRadius.circular(10),
                        gradient: ColorsApp.primaryGradient,
                      ),
                      width: 40,
                      child: SvgPicture.asset(
                        icon,
                        width: 20,
                        height: 20,
                        color: ColorsApp.surface,
                      ),
                    )
                  : SvgPicture.asset(
                      icon,
                      width: 25,
                      height: 25,
                      color: ColorsApp.textSecondary,
                    ),
            ),
            SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: isSelected
                    ? ColorsApp.primary.withOpacity(0.8)
                    : ColorsApp.textSecondary.withOpacity(0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
