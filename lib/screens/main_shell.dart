import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_decorations.dart';
import '../widgets/app_bottom_navigation.dart';
import '../widgets/app_message.dart';
import '../widgets/floating_sparkle.dart';
import 'bookings_screen.dart';
import 'dashboard_screen.dart';
import 'explore_screen.dart';
import 'profile_screen.dart';

/// Hosts the four tabs and the shared bottom navigation bar.
/// Tabs stay alive while hidden, and cross-fade when switched.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const List<Widget> _tabs = [
    DashboardScreen(),
    ExploreScreen(),
    BookingsScreen(),
    ProfileScreen(),
  ];

  void _selectTab(int index) {
    if (index == _index) return;
    setState(() => _index = index);
  }

  void _showQuickActions() {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Quick actions',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                _QuickActionTile(
                  icon: const FloatingSparkle(size: 20, color: AppColors.accent),
                  title: 'Plan a new trip',
                  subtitle: 'Let AI build an itinerary',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _selectTab(1);
                  },
                ),
                _QuickActionTile(
                  icon: const Icon(Icons.add_location_alt_outlined, color: AppColors.textPrimary),
                  title: 'Add an activity',
                  subtitle: 'Insert a stop into a day',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    showAppMessage(context, 'Activity added to Day 1 (demo)', aboveTabBar: true);
                  },
                ),
                _QuickActionTile(
                  icon: const Icon(Icons.restaurant_outlined, color: AppColors.textPrimary),
                  title: 'Book a restaurant',
                  subtitle: 'Reserve a table for your group',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    showAppMessage(context, 'Table request sent (demo)', aboveTabBar: true);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          for (var i = 0; i < _tabs.length; i++)
            Positioned.fill(
              child: IgnorePointer(
                ignoring: i != _index,
                child: AnimatedOpacity(
                  opacity: i == _index ? 1 : 0,
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOut,
                  child: _tabs[i],
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _index,
        onTabSelected: _selectTab,
        onPlusTap: _showQuickActions,
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final Widget icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: AppDecorations.card(radius: 18),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColors.surfaceMuted,
                shape: BoxShape.circle,
              ),
              child: icon,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
