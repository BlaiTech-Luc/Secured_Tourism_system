import 'package:flutter/material.dart';

enum TourMeTab {
  home(0, 'Home'),
  explore(1, 'Explore'),
  saved(2, 'Saved'),
  profile(3, 'Profile');

  const TourMeTab(this.index, this.label);
  final int index;
  final String label;
}

class TourMeShell extends StatefulWidget {
  const TourMeShell({
    super.key,
    required this.homeTab,
    required this.exploreTab,
    required this.savedTab,
    required this.profileTab,
    this.initialTab = TourMeTab.home,
    this.onTabChanged,
  });

  final Widget homeTab;
  final Widget exploreTab;
  final Widget savedTab;
  final Widget profileTab;
  final TourMeTab initialTab;
  final ValueChanged<TourMeTab>? onTabChanged;

  @override
  State<TourMeShell> createState() => _TourMeShellState();
}

class _TourMeShellState extends State<TourMeShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab.index;
  }

  void _handleDestinationSelected(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    widget.onTabChanged?.call(TourMeTab.values[index]);
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      widget.homeTab,
      widget.exploreTab,
      widget.savedTab,
      widget.profileTab,
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: tabs,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _handleDestinationSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
