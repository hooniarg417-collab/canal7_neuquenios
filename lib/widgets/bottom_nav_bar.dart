import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// 🧭 Barra de navegación inferior moderna, con animaciones suaves y vibración háptica.
class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const Color bordo = Color(0xFF801E2B);
  static const Color dorado = Color(0xFFD4AF37);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: NavigationBar(
          height: 65,
          backgroundColor: Colors.white,
          selectedIndex: currentIndex,
          onDestinationSelected: (index) {
            HapticFeedback.selectionClick(); // Vibración sutil al tocar
            onTap(index);
          },
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          indicatorColor: bordo.withOpacity(0.1),
          animationDuration: const Duration(milliseconds: 300),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: bordo),
              label: 'Inicio',
            ),
            NavigationDestination(
              icon: Icon(Icons.tv_outlined),
              selectedIcon: Icon(Icons.tv, color: bordo),
              label: 'Canal 7',
            ),
            NavigationDestination(
              icon: Icon(Icons.radio_outlined),
              selectedIcon: Icon(Icons.radio, color: bordo),
              label: 'Radio 7',
            ),
            NavigationDestination(
              icon: Icon(Icons.newspaper_outlined),
              selectedIcon: Icon(Icons.newspaper, color: bordo),
              label: 'Noticias',
            ),
            NavigationDestination(
              icon: Icon(Icons.group_outlined),
              selectedIcon: Icon(Icons.group, color: bordo),
              label: 'Comunidad',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings, color: bordo),
              label: 'Ajustes',
            ),
          ],
        ),
      ),
    );
  }
}
