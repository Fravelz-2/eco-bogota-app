import 'package:flutter/material.dart';

import '../repositories/auth_repository.dart';
import 'education_screen.dart';
import 'home_screen.dart';
import 'map_screen.dart';
import 'profile_screen.dart';
import 'stats_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.auth,
    required this.isDarkMode,
    required this.onThemeChanged,
    required this.onLogout,
  });

  final AuthRepository auth;
  final bool isDarkMode;
  final ValueChanged<bool> onThemeChanged;
  final VoidCallback onLogout;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  late final List<Widget> _screens;

  static const _tabLabels = ['Inicio', 'Mapa', 'Educación', 'Impacto', 'Perfil'];

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreen(auth: widget.auth),
      const MapScreen(),
      const EducationScreen(),
      const StatsScreen(),
      ProfileScreen(
        auth: widget.auth,
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
        onLogout: widget.onLogout,
      ),
    ];
  }

  @override
  void didUpdateWidget(covariant MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isDarkMode != widget.isDarkMode) {
      _screens[4] = ProfileScreen(
        auth: widget.auth,
        isDarkMode: widget.isDarkMode,
        onThemeChanged: widget.onThemeChanged,
        onLogout: widget.onLogout,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: _screens,
      ),
      bottomNavigationBar: Semantics(
        container: true,
        label: 'Navegación principal',
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: List.generate(_tabLabels.length, (i) {
            final label = _tabLabels[i];
            return NavigationDestination(
              icon: Semantics(
                excludeSemantics: true,
                child: _iconForIndex(i, selected: false),
              ),
              selectedIcon: Semantics(
                excludeSemantics: true,
                child: _iconForIndex(i, selected: true),
              ),
              label: label,
            );
          }),
        ),
      ),
    );
  }

  Widget _iconForIndex(int index, {required bool selected}) {
    switch (index) {
      case 0:
        return Icon(selected ? Icons.home : Icons.home_outlined);
      case 1:
        return Icon(selected ? Icons.map : Icons.map_outlined);
      case 2:
        return Icon(selected ? Icons.menu_book : Icons.menu_book_outlined);
      case 3:
        return Icon(selected ? Icons.bar_chart : Icons.bar_chart_outlined);
      default:
        return Icon(selected ? Icons.person : Icons.person_outline);
    }
  }
}
