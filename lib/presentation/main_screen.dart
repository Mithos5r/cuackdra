import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'home/home_content.dart';
import 'search/search_content.dart';
import 'profile/profile_content.dart';
import 'commons/widgets/cuackdra/bottom_nav_bar.dart';

const _kTabFade = Duration(milliseconds: 200);

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final current = navigationShell.currentIndex;
    final instant = MediaQuery.disableAnimationsOf(context);

    return Scaffold(
      body: Stack(
        children: [
          _Tab(index: 0, active: current, instant: instant, child: const HomeContent()),
          _Tab(index: 1, active: current, instant: instant, child: const SearchContent()),
          _Tab(index: 2, active: current, instant: instant, child: const ProfileContent()),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: CuackdraBottomNavBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
        ),
      ),
    );
  }
}

/// Wrapper que realiza un cross-fade entre tabs: el tab activo se muestra a
/// opacidad 1 mientras los inactivos están a 0 con [IgnorePointer], y al
/// cambiar [active] ambos animan simultáneamente sin fondo en blanco.
class _Tab extends StatelessWidget {
  final int index;
  final int active;
  final bool instant;
  final Widget child;

  const _Tab({
    required this.index,
    required this.active,
    required this.instant,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: index != active,
      child: AnimatedOpacity(
        opacity: index == active ? 1.0 : 0.0,
        duration: instant ? Duration.zero : _kTabFade,
        curve: Curves.easeInOutCubic,
        child: child,
      ),
    );
  }
}