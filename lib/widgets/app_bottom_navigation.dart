import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import 'pressable_scale.dart';

/// Floating iOS-style tab bar with a central plus button.
///
/// [currentIndex] is the tab index: 0 Dashboard, 1 Explore, 2 Bookings, 3 Profile.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
    required this.onPlusTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onPlusTap;

  static const List<_NavItemData> _items = [
    _NavItemData('Dashboard', Icons.home_outlined, Icons.home_rounded),
    _NavItemData('Explore', Icons.explore_outlined, Icons.explore_rounded),
    _NavItemData('Bookings', Icons.calendar_today_outlined, Icons.calendar_month_rounded),
    _NavItemData('Profile', Icons.person_outline_rounded, Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        height: 68,
        decoration: AppDecorations.card(radius: 28),
        child: Row(
          children: [
            Expanded(child: _NavSlot(data: _items[0], selected: currentIndex == 0, onTap: () => onTabSelected(0))),
            Expanded(child: _NavSlot(data: _items[1], selected: currentIndex == 1, onTap: () => onTabSelected(1))),
            Expanded(
              child: Center(
                child: PressableScale(
                  onTap: onPlusTap,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.35),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.add_rounded, color: Colors.white, size: 28),
                  ),
                ),
              ),
            ),
            Expanded(child: _NavSlot(data: _items[2], selected: currentIndex == 2, onTap: () => onTabSelected(2))),
            Expanded(child: _NavSlot(data: _items[3], selected: currentIndex == 3, onTap: () => onTabSelected(3))),
          ],
        ),
      ),
    );
  }
}

class _NavItemData {
  const _NavItemData(this.label, this.icon, this.activeIcon);

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class _NavSlot extends StatelessWidget {
  const _NavSlot({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  final _NavItemData data;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.ink : AppColors.textSecondary;

    return PressableScale(
      pressedScale: 0.92,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedScale(
            scale: selected ? 1.08 : 1.0,
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutBack,
            child: Icon(selected ? data.activeIcon : data.icon, size: 24, color: color),
          ),
          const SizedBox(height: 3),
          AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 260),
            style: TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: color,
            ),
            child: Text(data.label),
          ),
        ],
      ),
    );
  }
}
