import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/common.dart';
import '../widgets/plant_art.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  String _greeting() {
    int hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Morning';
    } else if (hour < 17) {
      return 'Afternoon';
    }
    return 'Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _hero(),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PrimaryButton(
                    label: 'Identify a plant',
                    color: AppColors.pink,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.identify);
                    },
                  ),
                  const SizedBox(height: 26),
                  const Text(
                    'Your garden',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  _gardenList(context),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const FloraisonBottomNav(current: AppTab.home),
    );
  }

  Widget _hero() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.heroTint,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 8, 22),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_greeting()}, $userName',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        height: 1.08,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Two plants need water today.',
                      style: TextStyle(fontSize: 14.5, color: AppColors.mutedDark),
                    ),
                  ],
                ),
              ),
              const PlantSprig(
                width: 130,
                height: 150,
                stemColor: AppColors.green,
                leafColor: AppColors.green,
                leafColorAlt: AppColors.leafDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _gardenList(BuildContext context) {
    List<Widget> rows = [];
    for (int i = 0; i < gardenPlants.length; i++) {
      rows.add(_plantRow(context, gardenPlants[i]));
      bool isLast = i == gardenPlants.length - 1;
      if (!isLast) {
        rows.add(const Divider(height: 1, thickness: 1, color: AppColors.divider));
      }
    }

    return WhiteCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Column(children: rows),
    );
  }

  Widget _plantRow(BuildContext context, GardenPlant plant) {
    VoidCallback? onTap;
    final String? route = plant.route;
    if (route != null) {
      onTap = () {
        Navigator.pushNamed(context, route);
      };
    }

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            const PlantIconTile(),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plant.name,
                    style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    plant.subtitle,
                    style: const TextStyle(fontSize: 13, color: AppColors.muted),
                  ),
                ],
              ),
            ),
            StatusPill(text: plant.status, kind: plant.kind),
          ],
        ),
      ),
    );
  }
}
