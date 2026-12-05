import 'package:flutter/material.dart';

import 'routes.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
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
      initialRoute: AppRoutes.welcome,
      routes: {
        AppRoutes.welcome: (context) => const WelcomeScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.signup: (context) => const SignupScreen(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.identify: (context) => const IdentifyScreen(),
        AppRoutes.health: (context) => const HealthScreen(),
        AppRoutes.growth: (context) => const GrowthScreen(),
        AppRoutes.crosses: (context) => const CrossesScreen(),
        AppRoutes.predict: (context) => const PredictScreen(),
      },
    );
  }
}
