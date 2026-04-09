import 'package:firstapp/Screens/calendar_screen.dart';
import 'package:firstapp/Screens/dashboard_screen.dart';
import 'package:firstapp/Screens/friends_screen.dart';
import 'package:firstapp/Screens/map_screen.dart';
import 'package:firstapp/Screens/user_profile_screen.dart';
import 'package:firstapp/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

/// Root shell that hosts the five main screens and the bottom navigation bar.
/// Uses [IndexedStack] so each tab preserves its scroll state.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const _screens = <Widget>[
    DashboardScreen(),
    MapScreen(),
    CalendarScreen(),
    FriendsScreen(),
    UserProfileScreen(),
  ];

  static const _items = <_NavItem>[
    _NavItem(icon: FontAwesomeIcons.house,        label: 'Home'),
    _NavItem(icon: FontAwesomeIcons.mapLocationDot, label: 'Map'),
    _NavItem(icon: FontAwesomeIcons.calendarDays,  label: 'Calendar'),
    _NavItem(icon: FontAwesomeIcons.userGroup,     label: 'Friends'),
    _NavItem(icon: FontAwesomeIcons.circleUser,    label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      // Preserve each screen's state when switching tabs.
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _ArenaNavBar(
        currentIndex: _currentIndex,
        items: _items,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// ─── Bottom Nav Bar ───────────────────────────────────────────────────────────

class _NavItem {
  const _NavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

class _ArenaNavBar extends StatelessWidget {
  const _ArenaNavBar({
    required this.currentIndex,
    required this.items,
    required this.onTap,
  });

  final int currentIndex;
  final List<_NavItem> items;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF122553),
        border: const Border(
          top: BorderSide(color: Color(0xFF282828), width: 1),
        )
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = i == currentIndex;
              final item = items[i];
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.easeInOut,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Active indicator dot
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: active ? 4 : 0,
                          height: active ? 4 : 0,
                          margin: EdgeInsets.only(bottom: active ? 4 : 0),
                          decoration: const BoxDecoration(
                            color: AppColors.neonGreen,
                            shape: BoxShape.circle,
                          ),
                        ),
                        FaIcon(
                          item.icon,
                          size: 18,
                          color: active
                              ? AppColors.neonGreen
                              : AppColors.textSecondary,
                        ),
                        const SizedBox(height: 4),
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 200),
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 10,
                            fontWeight: active
                                ? FontWeight.w700
                                : FontWeight.w400,
                            color: active
                                ? AppColors.neonGreen
                                : AppColors.textSecondary,
                          ),
                          child: Text(item.label),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
