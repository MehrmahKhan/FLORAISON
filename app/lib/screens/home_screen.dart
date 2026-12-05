import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/app_scaffold.dart';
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
    Widget body;
    if (isWide(context)) {
      body = _wideBody(context);
    } else {
      body = _narrowBody(context);
    }
    return AppScaffold(tab: AppTab.home, body: body);
  }

  // Phone layout
  Widget _narrowBody(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _narrowHero(context),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _identifyButton(context),
                const SizedBox(height: 26),
                _sectionTitle(),
                const SizedBox(height: 12),
                _gardenList(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _narrowHero(BuildContext context) {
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
          padding: const EdgeInsets.fromLTRB(24, 8, 8, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  _accountButton(context),
                ],
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(child: _greetingText(30)),
                  const PlantSprig(
                    width: 130,
                    height: 150,
                    stemColor: AppColors.green,
                    leafColor: AppColors.green,
                    leafColorAlt: AppColors.leafDark,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Laptop layout
  Widget _wideBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(40, 36, 40, 40),
      child: WidePage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(40, 32, 40, 32),
              decoration: BoxDecoration(
                color: AppColors.heroTint,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _greetingText(40),
                        const SizedBox(height: 24),
                        SizedBox(width: 280, child: _identifyButton(context)),
                      ],
                    ),
                  ),
                  const PlantSprig(
                    width: 170,
                    height: 200,
                    stemColor: AppColors.green,
                    leafColor: AppColors.green,
                    leafColorAlt: AppColors.leafDark,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _sectionTitle(),
            const SizedBox(height: 14),
            _gardenGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _greetingText(double size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${_greeting()}, $userName',
          style: TextStyle(fontSize: size, fontWeight: FontWeight.w800, height: 1.08),
        ),
        const SizedBox(height: 10),
        const Text(
          'Two plants need water today.',
          style: TextStyle(fontSize: 15, color: AppColors.mutedDark),
        ),
      ],
    );
  }

  Widget _accountButton(BuildContext context) {
    return PopupMenuButton<String>(
      tooltip: 'Account',
      onSelected: (value) {
        if (value == 'logout') {
          logOut(context);
        }
      },
      itemBuilder: (context) {
        List<PopupMenuEntry<String>> items = [];
        items.add(const PopupMenuItem<String>(value: 'logout', child: Text('Log out')));
        return items;
      },
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.only(right: 12),
        decoration: const BoxDecoration(color: AppColors.green, shape: BoxShape.circle),
        alignment: Alignment.center,
        child: Text(
          userName.substring(0, 1),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _identifyButton(BuildContext context) {
    return PrimaryButton(
      label: 'Identify a plant',
      color: AppColors.pink,
      onPressed: () {
        Navigator.pushNamed(context, AppRoutes.identify);
      },
    );
  }

  Widget _sectionTitle() {
    return const Text(
      'Your garden',
      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
    );
  }

  // One white card holding every plant, with lines between them (phone).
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

  // One card per plant, two or three across (laptop).
  Widget _gardenGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int columns = 2;
        if (constraints.maxWidth > 1000) {
          columns = 3;
        }
        double gap = 16;
        double cardWidth = (constraints.maxWidth - gap * (columns - 1)) / columns;

        List<Widget> cards = [];
        for (int i = 0; i < gardenPlants.length; i++) {
          cards.add(
            SizedBox(
              width: cardWidth,
              child: WhiteCard(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: _plantRow(context, gardenPlants[i]),
              ),
            ),
          );
        }

        return Wrap(spacing: gap, runSpacing: gap, children: cards);
      },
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
      borderRadius: BorderRadius.circular(12),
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
