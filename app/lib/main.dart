import 'package:flutter/material.dart';

import 'routes.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/identify_screen.dart';
import 'screens/health_screen.dart';
import 'screens/growth_screen.dart';
import 'screens/crosses_screen.dart';
import 'screens/predict_screen.dart';

void main() {
  runApp(const FloraisonApp());
}

class FloraisonApp extends StatelessWidget {
  const FloraisonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Floraison',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.identify: (context) => const IdentifyScreen(),
        AppRoutes.health: (context) => const HealthScreen(),
        AppRoutes.growth: (context) => const GrowthScreen(),
        AppRoutes.crosses: (context) => const CrossesScreen(),
        AppRoutes.predict: (context) => const PredictScreen(),
      },
      // On a wide browser window the app stays phone sized in the middle.
      builder: (context, child) {
        Widget page = const SizedBox();
        if (child != null) {
          page = child;
        }
        return Container(
          color: const Color(0xFFE6E4DC),
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: page,
          ),
        );
      },
    );
  }
}
