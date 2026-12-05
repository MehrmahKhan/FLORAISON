import 'package:flutter/material.dart';

import '../routes.dart';
import '../theme/app_colors.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/auth_widgets.dart';
import '../widgets/common.dart';
import '../widgets/plant_art.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> children = [];

    // On a phone the picture sits on top. On a laptop the green panel
    // on the left already shows it.
    if (!isWide(context)) {
      children.add(
        Container(
          height: 280,
          decoration: BoxDecoration(
            color: AppColors.heroTint,
            borderRadius: BorderRadius.circular(28),
          ),
          alignment: Alignment.center,
          child: const PlantSprig(
            width: 150,
            height: 210,
            stemColor: AppColors.green,
            leafColor: AppColors.green,
            leafColorAlt: AppColors.leafDark,
          ),
        ),
      );
      children.add(const SizedBox(height: 32));
    }

    children.add(
      const Text(
        'FLORAISON',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 2,
          color: AppColors.green,
        ),
      ),
    );
    children.add(const SizedBox(height: 10));
    children.add(
      const Text(
        'Your plants, understood.',
        style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, height: 1.15),
      ),
    );
    children.add(const SizedBox(height: 12));
    children.add(
      const Text(
        'Take a photo to find out what your plant is, how healthy it is and what it needs next. Breeders can plan and compare crosses too.',
        style: TextStyle(fontSize: 15.5, height: 1.5, color: AppColors.mutedDark),
      ),
    );
    children.add(const SizedBox(height: 32));
    children.add(
      PrimaryButton(
        label: 'Get started',
        color: AppColors.pink,
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.signup);
        },
      ),
    );
    children.add(const SizedBox(height: 12));
    children.add(
      OutlineActionButton(
        label: 'I already have an account',
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.login);
        },
      ),
    );

    return AuthLayout(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}
