import 'package:flutter/material.dart';

/// Bottom navigation skeleton for NomMetric with Home, Menu, and Profile
/// tabs.
///
/// Tapping a tab switches the visible placeholder content. UI only: no
/// backend, Firebase, or API logic is included. [onTabChanged] lets the
/// parent react to tab changes when this is integrated into the app flow.
class BottomNavSumit extends StatefulWidget {
  final int initialIndex;
  final ValueChanged<int>? onTabChanged;

  const BottomNavSumit({
    super.key,
    this.initialIndex = 0,
    this.onTabChanged,
  });

  @override
  State<BottomNavSumit> createState() => _BottomNavSumitState();
}

class _BottomNavSumitState extends State<BottomNavSumit> {
  late int _currentIndex;

  static const List<Widget> _pages = [
    _PlaceholderPage(icon: Icons.home_outlined, label: 'Home'),
    _PlaceholderPage(icon: Icons.restaurant_menu_outlined, label: 'Menu'),
    _PlaceholderPage(icon: Icons.person_outline, label: 'Profile'),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, _pages.length - 1);
  }

  void _onTap(int index) {
    if (index == _currentIndex) return;
    setState(() => _currentIndex = index);
    widget.onTabChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: _onTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu_outlined),
            activeIcon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final IconData icon;
  final String label;

  const _PlaceholderPage({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 56, color: Colors.grey.shade500),
          const SizedBox(height: 12),
          Text(
            label,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
