import 'package:flutter/material.dart';

import 'data/repositories/menu_repository.dart';
import 'ui/core/window_size.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';

void main() => runApp(const NusaKantinApp());

const Color _accent = Color(0xFFC62828);

class NusaKantinApp extends StatefulWidget {
  const NusaKantinApp({super.key});

  @override
  State<NusaKantinApp> createState() => _NusaKantinAppState();
}

class _NusaKantinAppState extends State<NusaKantinApp> {
  late final MenuViewModel _viewModel =
      MenuViewModel(repository: const MenuRepository());

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: _accent,
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        snackBarTheme:
            const SnackBarThemeData(behavior: SnackBarBehavior.floating),
      ),
      home: HomeShell(viewModel: _viewModel),
    );
  }
}

/// Kerangka navigasi: NavigationBar (HP) atau NavigationRail (tablet),
/// keduanya dibuat melayang berbentuk pil.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  Widget _pesananIcon({required bool selected}) {
    return ListenableBuilder(
      listenable: widget.viewModel,
      builder: (_, __) => Badge.count(
        count: widget.viewModel.totalCount,
        isLabelVisible: widget.viewModel.totalCount > 0,
        child: Icon(selected ? Icons.shopping_bag : Icons.shopping_bag_outlined),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final windowSize = windowSizeOf(context);

    final body = IndexedStack(
      index: _index,
      children: [
        MenuScreen(viewModel: widget.viewModel),
        PesananScreen(viewModel: widget.viewModel),
      ],
    );

    if (windowSize == WindowSize.compact) {
      return Scaffold(
        body: SafeArea(bottom: false, child: body),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: _FloatingPill(
                  radius: 36,
                  child: NavigationBarTheme(
                    data: NavigationBarThemeData(
                      backgroundColor: Colors.transparent,
                      surfaceTintColor: Colors.transparent,
                      elevation: 0,
                      height: 72,
                      indicatorColor: _accent.withAlpha(25),
                      indicatorShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      iconTheme: WidgetStateProperty.resolveWith(
                        (s) => IconThemeData(
                          color: s.contains(WidgetState.selected)
                              ? _accent
                              : Colors.black87,
                        ),
                      ),
                      labelTextStyle: WidgetStateProperty.resolveWith(
                        (s) => TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: s.contains(WidgetState.selected)
                              ? _accent
                              : Colors.black87,
                        ),
                      ),
                    ),
                    child: NavigationBar(
                      selectedIndex: _index,
                      labelBehavior:
                          NavigationDestinationLabelBehavior.onlyShowSelected,
                      onDestinationSelected: (i) => setState(() => _index = i),
                      destinations: [
                        const NavigationDestination(
                          icon: Icon(Icons.storefront_outlined),
                          selectedIcon: Icon(Icons.storefront),
                          label: 'Menu',
                        ),
                        NavigationDestination(
                          icon: _pesananIcon(selected: false),
                          selectedIcon: _pesananIcon(selected: true),
                          label: 'Pesanan',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 12, right: 4),
              child: Center(
                child: SizedBox(
                  height: 224,
                  child: _FloatingPill(
                    radius: 36,
                    child: NavigationRail(
                      minWidth: 84,
                      groupAlignment: 0,
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                      labelType: NavigationRailLabelType.selected,
                      indicatorColor: _accent.withAlpha(25),
                      indicatorShape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      selectedIconTheme: const IconThemeData(color: _accent),
                      unselectedIconTheme:
                          const IconThemeData(color: Colors.black87),
                      selectedLabelTextStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: _accent,
                      ),
                      selectedIndex: _index,
                      onDestinationSelected: (i) => setState(() => _index = i),
                      destinations: [
                        const NavigationRailDestination(
                          icon: Icon(Icons.storefront_outlined),
                          selectedIcon: Icon(Icons.storefront),
                          label: Text('Menu'),
                        ),
                        NavigationRailDestination(
                          icon: _pesananIcon(selected: false),
                          selectedIcon: _pesananIcon(selected: true),
                          label: const Text('Pesanan'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}

class _FloatingPill extends StatelessWidget {
  const _FloatingPill({required this.child, required this.radius});

  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: borderRadius,
        border: Border.all(color: const Color(0xFFD6DCF0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: borderRadius, child: child),
    );
  }
}
