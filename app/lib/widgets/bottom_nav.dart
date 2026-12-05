import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import 'plant_art.dart';

enum AppTab { home, scan, garden, breeding }

const List<AppTab> allTabs = [
  AppTab.home,
  AppTab.scan,
  AppTab.garden,
  AppTab.breeding,
];

String tabLabel(AppTab tab) {
  if (tab == AppTab.scan) {
    return 'Scan';
  } else if (tab == AppTab.garden) {
    return 'Garden';
  } else if (tab == AppTab.breeding) {
    return 'Breeding';
  }
  return 'Home';
}

IconData tabIcon(AppTab tab) {
  if (tab == AppTab.scan) {
    return Icons.center_focus_weak;
  } else if (tab == AppTab.garden) {
    return Icons.eco_outlined;
  } else if (tab == AppTab.breeding) {
    return Icons.local_florist_outlined;
  }
  return Icons.home_outlined;
}

String tabRoute(AppTab tab) {
  if (tab == AppTab.scan) {
    return AppRoutes.identify;
  } else if (tab == AppTab.garden) {
    return AppRoutes.growth;
  } else if (tab == AppTab.breeding) {
    return AppRoutes.crosses;
  }
  return AppRoutes.home;
}

// Moves to another tab. Home clears everything; other tabs keep Home
// underneath, so the back button goes home.
void openTab(BuildContext context, AppTab current, AppTab target) {
  if (target == current) {
    return;
  }
  String route = tabRoute(target);
  if (target == AppTab.home) {
    Navigator.pushNamedAndRemoveUntil(context, route, (r) => false);
  } else {
    Navigator.pushNamedAndRemoveUntil(
      context,
      route,
      (r) => r.settings.name == AppRoutes.home,
    );
  }
}

void logOut(BuildContext context) {
  Navigator.pushNamedAndRemoveUntil(context, AppRoutes.welcome, (r) => false);
}

// Bottom bar for phones and narrow windows.
class FloraisonBottomNav extends StatelessWidget {
  final AppTab current;

  const FloraisonBottomNav({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    List<Widget> items = [];
    for (int i = 0; i < allTabs.length; i++) {
      items.add(_navItem(context, allTabs[i]));
    }

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(height: 66, child: Row(children: items)),
      ),
    );
  }

  Widget _navItem(BuildContext context, AppTab tab) {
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
          openTab(context, current, tab);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(tabIcon(tab), color: color, size: 23),
            const SizedBox(height: 4),
            Text(
              tabLabel(tab),
              style: TextStyle(fontSize: 12, fontWeight: weight, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

// Sidebar for laptops and wide browser windows.
class FloraisonSideNav extends StatelessWidget {
  final AppTab current;

  const FloraisonSideNav({super.key, required this.current});

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];
    children.add(
      const Padding(
        padding: EdgeInsets.fromLTRB(22, 28, 22, 32),
        child: Row(
          children: [
            PlantSprig(
              width: 26,
              height: 30,
              stemColor: AppColors.green,
              leafColor: AppColors.green,
              leafColorAlt: AppColors.leafDark,
            ),
            SizedBox(width: 10),
            Text(
              'Floraison',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );

    for (int i = 0; i < allTabs.length; i++) {
      children.add(_sideItem(
        context: context,
        icon: tabIcon(allTabs[i]),
        label: tabLabel(allTabs[i]),
        selected: allTabs[i] == current,
        onTap: () {
          openTab(context, current, allTabs[i]);
        },
      ));
    }

    children.add(const Spacer());
    children.add(_sideItem(
      context: context,
      icon: Icons.logout,
      label: 'Log out',
      selected: false,
      onTap: () {
        logOut(context);
      },
    ));
    children.add(const SizedBox(height: 20));

    return Container(
      width: 240,
      decoration: const BoxDecoration(
        color: AppColors.card,
        border: Border(right: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
  }

  Widget _sideItem({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    Color color = AppColors.mutedDark;
    Color background = Colors.transparent;
    FontWeight weight = FontWeight.w500;
    if (selected) {
      color = AppColors.green;
      background = AppColors.greenTint;
      weight = FontWeight.w700;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 14),
                Text(
                  label,
                  style: TextStyle(fontSize: 15, fontWeight: weight, color: color),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
