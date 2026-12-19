import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'home/home_content.dart';
import 'search/search_content.dart';
import 'profile/profile_content.dart';
import 'commons/widgets/cuackdra/bottom_nav_bar.dart';

const _kTabFade = Duration(milliseconds: 200);

class MainScreen extends StatefulWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final Set<int> _visited = {widget.navigationShell.currentIndex};

  @override
  void didUpdateWidget(covariant MainScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    _visited.add(widget.navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final current = widget.navigationShell.currentIndex;
    _visited.add(current);
    final instant = MediaQuery.disableAnimationsOf(context);

    Widget tab(int index, Widget child) {
      return _Tab(
        index: index,
        active: current,
        instant: instant,
        child: _visited.contains(index) ? child : const SizedBox.shrink(),
      );
    }

    return Scaffold(
      body: Stack(
        children: [
          tab(0, const HomeContent()),
          tab(1, const SearchContent()),
          tab(2, const ProfileContent()),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: CuackdraBottomNavBar(
          currentIndex: widget.navigationShell.currentIndex,
          onTap: (index) => widget.navigationShell.goBranch(
            index,
            initialLocation: index == widget.navigationShell.currentIndex,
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
