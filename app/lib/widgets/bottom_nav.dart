import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';

enum AppTab { home, scan, garden, breeding }

class FloraisonBottomNav extends StatelessWidget {
  final AppTab current;

  const FloraisonBottomNav({super.key, required this.current});

  void _openTab(BuildContext context, AppTab tab) {
    if (tab == current) {
      return;
    }

    String route = AppRoutes.home;
    if (tab == AppTab.scan) {
      route = AppRoutes.identify;
    } else if (tab == AppTab.garden) {
      route = AppRoutes.growth;
    } else if (tab == AppTab.breeding) {
      route = AppRoutes.crosses;
    }

    if (route == AppRoutes.home) {
      // Going home clears everything else.
      Navigator.pushNamedAndRemoveUntil(context, route, (r) => false);
    } else {
      // Other tabs keep the first screen underneath, so back goes home.
      Navigator.pushNamedAndRemoveUntil(context, route, (r) => r.isFirst);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              _navItem(context, AppTab.home, Icons.home_outlined, 'Home'),
              _navItem(context, AppTab.scan, Icons.center_focus_weak, 'Scan'),
              _navItem(context, AppTab.garden, Icons.eco_outlined, 'Garden'),
              _navItem(context, AppTab.breeding, Icons.local_florist_outlined,
                  'Breeding'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
      BuildContext context, AppTab tab, IconData icon, String label) {
    bool active = tab == current;
    Color color = AppColors.navInactive;
    FontWeight weight = FontWeight.w500;
    if (active) {
      color = AppColors.green;
      weight = FontWeight.w700;
    }

    return Expanded(
      child: InkWell(
        onTap: () {
          _openTab(context, tab);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 23),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(fontSize: 12, fontWeight: weight, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
